"""Esquemas Pydantic de entrada y salida para la API de Forja."""

from datetime import datetime
from pydantic import BaseModel, EmailStr, Field, field_validator


class HealthResponse(BaseModel):
    """Respuesta del endpoint de estado del servidor."""

    status: str
    service: str
    database: str


class ProjectOut(BaseModel):
    """Representación pública de un caso de éxito / proyecto destacado."""

    id: str
    slug: str
    title: str
    category: str
    client_type: str
    summary: str
    impact_metric: str
    stack: list[str]
    featured: bool
    created_at: datetime


class LeadCreate(BaseModel):
    """Datos requeridos para registrar una consulta o cotización."""

    name: str = Field(..., min_length=2, max_length=120)
    email: EmailStr
    company: str = Field(..., min_length=2, max_length=160)
    project_type: str = Field(..., min_length=2, max_length=100)
    budget_range: str = Field(..., min_length=2, max_length=100)
    message: str = Field(..., min_length=10, max_length=3000)

    @field_validator("name", "company", "project_type", "budget_range", "message", mode="before")
    @classmethod
    def strip_and_require_content(cls, value: str) -> str:
        """Elimina espacios sobrantes y valida que el texto no quede vacío."""
        if not isinstance(value, str):
            return value
        cleaned = value.strip()
        if not cleaned:
            raise ValueError("El campo no puede estar vacío.")
        return cleaned


class LeadOut(BaseModel):
    """Representación de un lead almacenado en MongoDB."""

    id: str
    name: str
    email: EmailStr
    company: str
    project_type: str
    budget_range: str
    message: str
    created_at: datetime
