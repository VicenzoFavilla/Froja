"""Endpoint de verificación de estado de servidor y base de datos."""

from fastapi import APIRouter, Depends, status
from fastapi.responses import JSONResponse
from pymongo.database import Database
from pymongo.errors import PyMongoError

from app.database import get_db
from app.schemas import HealthResponse

router = APIRouter(prefix="/api", tags=["health"])


@router.get("/health", response_model=HealthResponse)
def health_check(db: Database = Depends(get_db)) -> HealthResponse | JSONResponse:
    """Verifica que la API y la conexión a MongoDB respondan correctamente."""
    try:
        db.command("ping")
        return HealthResponse(status="ok", service="forja-api", database="connected")
    except PyMongoError:
        return JSONResponse(
            status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
            content={"status": "degraded", "service": "forja-api", "database": "disconnected"},
        )
