from datetime import datetime
from typing import List, Optional
from enum import Enum
from sqlmodel import SQLModel, Field, Relationship
from sqlalchemy import Column, Float


class TransactionType(str, Enum):
    deposit = "deposit"
    withdrawal = "withdrawal"


class User(SQLModel, table=True):
    id: Optional[int] = Field(default=None, primary_key=True)
    username: str = Field(index=True, nullable=False, unique=True)
    hashed_password: str
    account: Optional["Account"] = Relationship(back_populates="user")


class Account(SQLModel, table=True):
    id: Optional[int] = Field(default=None, primary_key=True)
    number: str = Field(index=True, nullable=False, unique=True)
    balance: float = Field(default=0.0, sa_column=Column(
        Float, default=0.0, nullable=False))
    user_id: Optional[int] = Field(default=None, foreign_key="user.id")
    user: Optional[User] = Relationship(back_populates="account")
    transactions: List["Transaction"] = Relationship(back_populates="account")


class Transaction(SQLModel, table=True):
    id: Optional[int] = Field(default=None, primary_key=True)
    account_id: int = Field(foreign_key="account.id")
    type: TransactionType
    amount: float = Field(sa_column=Column(Float, nullable=False))
    description: Optional[str] = None
    created_at: datetime = Field(
        default_factory=datetime.utcnow, nullable=False)
    account: Optional[Account] = Relationship(back_populates="transactions")
