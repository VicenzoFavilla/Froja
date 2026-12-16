"""Suite de pruebas para endpoints de salud, proyectos y leads con MongoDB simulado."""

from fastapi.testclient import TestClient
import mongomock
import pytest

from app import main as app_main
from app.database import get_db
from seed import seed_projects


@pytest.fixture()
def client(monkeypatch: pytest.MonkeyPatch):
    """Entrega un TestClient conectado a una instancia aislada de mongomock."""
    mock_client = mongomock.MongoClient()
    test_db = mock_client["forja_test_db"]
    seed_projects(test_db)

    monkeypatch.setenv("ADMIN_API_KEY", "test-secret-admin-key")
    monkeypatch.setattr(app_main, "get_database", lambda: test_db)
    monkeypatch.setattr(app_main, "close_client", lambda: None)

    app = app_main.create_app()
    app.dependency_overrides[get_db] = lambda: test_db

    with TestClient(app) as test_client:
        yield test_client

    app.dependency_overrides.clear()
    mock_client.close()


def test_root_returns_service_links(client: TestClient) -> None:
    """GET / debe responder 200 con enlaces útiles en lugar de 404."""
    response = client.get("/")
    assert response.status_code == 200
    assert response.json()["service"] == "forja-api"
    assert response.json()["docs"] == "/docs"


def test_health_returns_ok(client: TestClient) -> None:
    """GET /api/health debe confirmar estado operativo y conexión a MongoDB."""
    response = client.get("/api/health")
    assert response.status_code == 200
    assert response.json() == {
        "status": "ok",
        "service": "forja-api",
        "database": "connected",
    }


def test_list_projects_returns_seeded_projects_and_filters(client: TestClient) -> None:
    """GET /api/projects debe devolver los 3 proyectos semilla y filtrar por categoría."""
    all_response = client.get("/api/projects")
    assert all_response.status_code == 200
    projects = all_response.json()
    assert len(projects) == 3
    assert {item["category"] for item in projects} == {
        "Gestión y Ventas",
        "Automatización",
        "Plataforma Web",
    }
    assert all(isinstance(item["id"], str) and item["id"] for item in projects)

    filtered_response = client.get("/api/projects", params={"category": "Automatización"})
    assert filtered_response.status_code == 200
    filtered = filtered_response.json()
    assert len(filtered) == 1
    assert filtered[0]["slug"] == "motor-automatizacion-conciliacion"


def test_create_lead_validates_and_persists(client: TestClient) -> None:
    """POST /api/leads debe crear un lead válido con HTTP 201 y normalizar email."""
    payload = {
        "name": "Lucía Méndez",
        "email": "Lucia@Empresa.com",
        "company": "Distribuidora Sur",
        "project_type": "Plataforma Web",
        "budget_range": "USD 5.000 - 12.000",
        "message": "Necesitamos un portal B2B conectado a nuestro ERP actual.",
    }
    response = client.post("/api/leads", json=payload)
    assert response.status_code == 201
    created = response.json()
    assert created["id"]
    assert created["name"] == "Lucía Méndez"
    assert created["email"] == "lucia@empresa.com"
    assert created["company"] == "Distribuidora Sur"
    assert "created_at" in created


def test_create_lead_rejects_invalid_payload(client: TestClient) -> None:
    """POST /api/leads debe rechazar email inválido y mensaje demasiado corto."""
    bad_payload = {
        "name": "   ",
        "email": "correo-invalido",
        "company": "ACME",
        "project_type": "Automatización",
        "budget_range": "USD 3.000 - 5.000",
        "message": "corto",
    }
    response = client.post("/api/leads", json=bad_payload)
    assert response.status_code == 422


def test_get_leads_requires_valid_admin_key(client: TestClient) -> None:
    """GET /api/leads debe protegerse con X-Admin-Key y listar los leads creados."""
    lead_payload = {
        "name": "Martín Rojas",
        "email": "martin@logistica.io",
        "company": "Logística Norte",
        "project_type": "Automatización",
        "budget_range": "USD 5.000 - 12.000",
        "message": "Queremos automatizar la conciliación de facturas y remitos.",
    }
    post_res = client.post("/api/leads", json=lead_payload)
    assert post_res.status_code == 201

    no_header = client.get("/api/leads")
    assert no_header.status_code == 401

    wrong_header = client.get("/api/leads", headers={"X-Admin-Key": "clave-incorrecta"})
    assert wrong_header.status_code == 403

    valid_header = client.get("/api/leads", headers={"X-Admin-Key": "test-secret-admin-key"})
    assert valid_header.status_code == 200
    leads = valid_header.json()
    assert len(leads) == 1
    assert leads[0]["email"] == "martin@logistica.io"
