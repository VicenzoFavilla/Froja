"""Endpoints públicos para consultar proyectos y casos de éxito de Forja."""

from fastapi import APIRouter, Depends, Query
from pymongo import ASCENDING, DESCENDING
from pymongo.database import Database

from app.database import get_db
from app.models import PROJECTS_COLLECTION, serialize_doc
from app.schemas import ProjectOut

router = APIRouter(prefix="/api/projects", tags=["projects"])


@router.get("", response_model=list[ProjectOut])
def list_projects(
    category: str | None = Query(default=None, description="Filtrar por categoría de proyecto"),
    db: Database = Depends(get_db),
) -> list[ProjectOut]:
    """Devuelve el listado de casos de éxito ordenados por relevancia."""
    query: dict[str, str] = {}
    if category and category.strip() and category.strip().lower() != "todos":
        query["category"] = category.strip()

    cursor = (
        db[PROJECTS_COLLECTION]
        .find(query)
        .sort([("featured", DESCENDING), ("created_at", ASCENDING)])
    )
    return [ProjectOut(**serialize_doc(doc)) for doc in cursor]
