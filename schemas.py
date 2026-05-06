from datetime import datetime
from enum import Enum
from typing import List, Optional
from pydantic import BaseModel, ConfigDict, constr, PositiveFloat


class UserCreate(BaseModel):
    username: constr(min_length=3, max_length=50)
    password: constr(min_length=6)


class Token(BaseModel):
    access_token: str
    token_type: str


class TransactionType(str, Enum):
    deposit = "deposit"
    withdrawal = "withdrawal"


class TransactionCreate(BaseModel):
    type: TransactionType
    amount: PositiveFloat
    description: Optional[str] = None


class TransactionRead(BaseModel):
    id: int
    type: TransactionType
    amount: float
    description: Optional[str]
    created_at: datetime

    model_config = ConfigDict(from_attributes=True)


class AccountRead(BaseModel):
    id: int
    number: str
    balance: float
    user_id: Optional[int]

    model_config = ConfigDict(from_attributes=True)


class StatementResponse(BaseModel):
    account: AccountRead
    transactions: List[TransactionRead]
    total_deposits: float
    total_withdrawals: float
