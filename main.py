from datetime import datetime, timedelta, timezone
from typing import Optional

from fastapi import Depends, FastAPI, HTTPException, status
from fastapi.security import OAuth2PasswordRequestForm
from sqlalchemy.exc import IntegrityError
from sqlmodel import select

from auth import create_access_token, get_current_user, get_password_hash, verify_password
from database import async_session, init_db
from models import Account, Transaction, TransactionType, User
from schemas import (
    AccountRead,
    StatementResponse,
    Token,
    TransactionCreate,
    TransactionRead,
    UserCreate,
)

app = FastAPI(
    title="API Bancária Assíncrona",
    version="1.0.0",
    description="API para depósitos, saques e extratos com autenticação JWT.",
)


@app.on_event("startup")
async def startup_event() -> None:
    await init_db()


@app.post("/register", response_model=Token, status_code=status.HTTP_201_CREATED)
async def register(user_create: UserCreate) -> Token:
    async with async_session() as session:
        user = User(username=user_create.username,
                    hashed_password=get_password_hash(user_create.password))
        account = Account(
            number=f"ACC-{user_create.username.upper()}-{int(datetime.now(timezone.utc).timestamp())}", balance=0.0, user=user)
        session.add(user)
        session.add(account)

        try:
            await session.commit()
            await session.refresh(user)
        except IntegrityError:
            await session.rollback()
            raise HTTPException(
                status_code=status.HTTP_400_BAD_REQUEST, detail="Usuário já existe.")

    access_token = create_access_token({"sub": user.username})
    return {"access_token": access_token, "token_type": "bearer"}


@app.post("/login", response_model=Token)
async def login(form_data: OAuth2PasswordRequestForm = Depends()) -> Token:
    async with async_session() as session:
        statement = select(User).where(User.username == form_data.username)
        result = await session.exec(statement)
        user = result.one_or_none()

        if user is None or not verify_password(form_data.password, user.hashed_password):
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Usuário ou senha inválidos.",
                headers={"WWW-Authenticate": "Bearer"},
            )

    access_token = create_access_token({"sub": user.username})
    return {"access_token": access_token, "token_type": "bearer"}


@app.post("/transactions", response_model=TransactionRead, status_code=status.HTTP_201_CREATED)
async def create_transaction(
    transaction: TransactionCreate,
    current_user: User = Depends(get_current_user),
) -> Transaction:
    async with async_session() as session:
        statement = select(Account).where(Account.user_id == current_user.id)
        account = (await session.exec(statement)).one_or_none()
        if account is None:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND, detail="Conta não encontrada.")

        if transaction.type == TransactionType.withdrawal and transaction.amount > account.balance:
            raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST,
                                detail="Saldo insuficiente para saque.")

        if transaction.type == TransactionType.deposit:
            account.balance += transaction.amount
        else:
            account.balance -= transaction.amount

        transaction_record = Transaction(
            account_id=account.id,
            type=transaction.type,
            amount=transaction.amount,
            description=transaction.description,
            created_at=datetime.now(timezone.utc),
        )
        session.add(account)
        session.add(transaction_record)
        await session.commit()
        await session.refresh(transaction_record)

        return transaction_record


@app.get("/accounts/me/statement", response_model=StatementResponse)
async def get_statement(current_user: User = Depends(get_current_user)) -> StatementResponse:
    async with async_session() as session:
        account_stmt = select(Account).where(
            Account.user_id == current_user.id)
        account = (await session.exec(account_stmt)).one_or_none()
        if account is None:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND, detail="Conta não encontrada.")

        transaction_stmt = select(Transaction).where(
            Transaction.account_id == account.id).order_by(Transaction.created_at)
        result = await session.exec(transaction_stmt)
        transactions = result.all()

        total_deposits = sum(
            tx.amount for tx in transactions if tx.type == TransactionType.deposit)
        total_withdrawals = sum(
            tx.amount for tx in transactions if tx.type == TransactionType.withdrawal)

        return StatementResponse(
            account=AccountRead.model_validate(account),
            transactions=transactions,
            total_deposits=total_deposits,
            total_withdrawals=total_withdrawals,
        )


@app.get("/accounts/me", response_model=AccountRead)
async def get_account(current_user: User = Depends(get_current_user)) -> AccountRead:
    async with async_session() as session:
        statement = select(Account).where(Account.user_id == current_user.id)
        account = (await session.exec(statement)).one_or_none()
        if account is None:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND, detail="Conta não encontrada.")
        return account
