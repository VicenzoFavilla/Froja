"""Endpoints para recibir y consultar leads comerciales de Forja."""

from datetime import datetime, timezone
import secrets

from fastapi import APIRouter, Depends, Header, HTTPException, status
from pymongo import DESCENDING
from pymongo.database import Database

from app.config import get_settings
from app.database import get_db
from app.models import LEADS_COLLECTION, serialize_doc
from app.schemas import LeadCreate, LeadOut

router = APIRouter(prefix="/api/leads", tags=["leads"])


def _verify_admin_key(x_admin_key: str | None = Header(default=None, alias="X-Admin-Key")) -> None:
    """Valida el header X-Admin-Key contra ADMIN_API_KEY configurado en entorno."""
    if not x_admin_key:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Falta el header X-Admin-Key.",
        )
    expected_key = get_settings().admin_api_key
    if not secrets.compare_digest(x_admin_key, expected_key):
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Clave de administración inválida.",
        )


@router.post("", response_model=LeadOut, status_code=status.HTTP_201_CREATED)
def create_lead(payload: LeadCreate, db: Database = Depends(get_db)) -> LeadOut:
    """Valida y registra una nueva consulta de cliente potencial en MongoDB."""
    document = payload.model_dump()
    document["email"] = str(payload.email).lower()
    document["created_at"] = datetime.now(timezone.utc)

    result = db[LEADS_COLLECTION].insert_one(document)
    document["_id"] = result.inserted_id
    return LeadOut(**serialize_doc(document))


@router.get("", response_model=list[LeadOut], dependencies=[Depends(_verify_admin_key)])
def list_leads(db: Database = Depends(get_db)) -> list[LeadOut]:
    """Devuelve los leads recibidos ordenados del más reciente al más antiguo."""
    cursor = db[LEADS_COLLECTION].find().sort([("created_at", DESCENDING)])
    return [LeadOut(**serialize_doc(doc)) for doc in cursor]
