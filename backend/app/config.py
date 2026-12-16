"""Configuración de entorno para la API de Forja."""

from dataclasses import dataclass
import os
from pathlib import Path

from dotenv import load_dotenv

BASE_DIR = Path(__file__).resolve().parent.parent
load_dotenv(BASE_DIR / ".env")


@dataclass(frozen=True)
class Settings:
    """Valores de configuración cargados desde variables de entorno."""

    mongodb_uri: str
    mongodb_db_name: str
    admin_api_key: str
    cors_origins: list[str]


def get_settings() -> Settings:
    """Construye la configuración actual leyendo las variables de entorno."""
    raw_origins = os.getenv(
        "CORS_ORIGINS",
        "http://localhost:3000,http://localhost:8080,http://127.0.0.1:8080",
    )
    cors_origins = [origin.strip() for origin in raw_origins.split(",") if origin.strip()]
    return Settings(
        mongodb_uri=os.getenv("MONGODB_URI", "mongodb://localhost:27017"),
        mongodb_db_name=os.getenv("MONGODB_DB_NAME", "forja_db"),
        admin_api_key=os.getenv("ADMIN_API_KEY", "forja-dev-admin-key-change-me"),
        cors_origins=cors_origins,
    )
