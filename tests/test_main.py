import importlib

import pytest
import pytest_asyncio
from httpx import ASGITransport, AsyncClient


@pytest_asyncio.fixture
async def client(tmp_path, monkeypatch):
    db_path = tmp_path / "test_bank.db"
    monkeypatch.setenv("DATABASE_URL", f"sqlite+aiosqlite:///{db_path}")

    import database
    import auth
    import main

    importlib.reload(database)
    importlib.reload(auth)
    importlib.reload(main)

    await database.init_db()

    transport = ASGITransport(app=main.app)
    async with AsyncClient(transport=transport, base_url="http://test") as async_client:
        yield async_client


@pytest.mark.asyncio
async def test_register_login_and_statement(client: AsyncClient):
    register_response = await client.post(
        "/register",
        json={"username": "testuser", "password": "senha123"},
    )
    assert register_response.status_code == 201
    assert "access_token" in register_response.json()

    token = register_response.json()["access_token"]

    login_response = await client.post(
        "/login",
        data={"username": "testuser", "password": "senha123",
              "grant_type": "password"},
    )
    assert login_response.status_code == 200
    assert login_response.json()["access_token"]

    auth_header = {"Authorization": f"Bearer {token}"}

    deposit_response = await client.post(
        "/transactions",
        json={"type": "deposit", "amount": 150.0,
              "description": "Depósito inicial"},
        headers=auth_header,
    )
    assert deposit_response.status_code == 201
    assert deposit_response.json()["amount"] == 150.0

    withdraw_response = await client.post(
        "/transactions",
        json={"type": "withdrawal", "amount": 50.0, "description": "Saque"},
        headers=auth_header,
    )
    assert withdraw_response.status_code == 201
    assert withdraw_response.json()["amount"] == 50.0

    statement_response = await client.get("/accounts/me/statement", headers=auth_header)
    assert statement_response.status_code == 200
    statement = statement_response.json()
    assert statement["total_deposits"] == 150.0
    assert statement["total_withdrawals"] == 50.0
    assert len(statement["transactions"]) == 2


@pytest.mark.asyncio
async def test_withdraw_insufficient_balance(client: AsyncClient):
    register_response = await client.post(
        "/register",
        json={"username": "testuser2", "password": "senha456"},
    )
    token = register_response.json()["access_token"]
    auth_header = {"Authorization": f"Bearer {token}"}

    response = await client.post(
        "/transactions",
        json={"type": "withdrawal", "amount": 10.0,
              "description": "Saque sem saldo"},
        headers=auth_header,
    )

    assert response.status_code == 400
    assert response.json()["detail"] == "Saldo insuficiente para saque."
