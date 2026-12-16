"""Punto de entrada de la aplicación FastAPI para Forja."""

from contextlib import asynccontextmanager
import logging

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pymongo.errors import PyMongoError

from app.config import get_settings
from app.database import close_client, ensure_indexes, get_database
from app.routers import health, leads, projects

logger = logging.getLogger(__name__)


@asynccontextmanager
async def lifespan(_app: FastAPI):
    """Inicializa índices en MongoDB al arrancar y cierra conexiones al apagar."""
    try:
        ensure_indexes(get_database())
    except PyMongoError as exc:
        logger.warning("No se pudieron inicializar índices en MongoDB al arrancar: %s", exc)
    yield
    close_client()


def create_app() -> FastAPI:
    """Construye y configura la instancia FastAPI de Forja."""
    settings = get_settings()
    app = FastAPI(
        title="Forja API",
        description="API comercial y de casos de éxito para Forja",
        version="1.0.0",
        lifespan=lifespan,
    )

    app.add_middleware(
        CORSMiddleware,
        allow_origins=settings.cors_origins,
        allow_origin_regex=r"^https?://(localhost|127\.0\.0\.1)(:\d+)?$",
        allow_credentials=True,
        allow_methods=["GET", "POST", "OPTIONS"],
        allow_headers=["Content-Type", "X-Admin-Key", "Authorization"],
    )

    @app.get("/", tags=["root"])
    def root() -> dict[str, str]:
        """Devuelve metadatos básicos y rutas principales de la API de Forja."""
        return {
            "service": "forja-api",
            "status": "ok",
            "docs": "/docs",
            "health": "/api/health",
            "projects": "/api/projects",
        }

    app.include_router(health.router)
    app.include_router(projects.router)
    app.include_router(leads.router)
    return app


app = create_app()
