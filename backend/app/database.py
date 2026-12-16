"""Conexión y utilidades de base de datos MongoDB mediante PyMongo."""

from pymongo import ASCENDING, DESCENDING, MongoClient
from pymongo.database import Database

from app.config import get_settings

_client: MongoClient | None = None


def get_client() -> MongoClient:
    """Devuelve el cliente singleton de MongoDB."""
    global _client
    if _client is None:
        settings = get_settings()
        _client = MongoClient(
            settings.mongodb_uri,
            serverSelectionTimeoutMS=3000,
        )
    return _client


def get_database() -> Database:
    """Obtiene la instancia de base de datos configurada para Forja."""
    settings = get_settings()
    return get_client()[settings.mongodb_db_name]


def get_db() -> Database:
    """Dependencia de FastAPI para inyectar la base de datos MongoDB."""
    return get_database()


def ensure_indexes(db: Database) -> None:
    """Crea los índices necesarios en las colecciones de proyectos y leads."""
    db["projects"].create_index([("slug", ASCENDING)], unique=True)
    db["projects"].create_index([("category", ASCENDING)])
    db["leads"].create_index([("created_at", DESCENDING)])


def close_client() -> None:
    """Cierra la conexión activa de MongoClient si existe."""
    global _client
    if _client is not None:
        _client.close()
        _client = None
