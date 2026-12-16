"""Definición de colecciones MongoDB y utilidades de serialización."""

from datetime import datetime, timezone
from typing import Any

PROJECTS_COLLECTION = "projects"
LEADS_COLLECTION = "leads"


def _normalize_utc(value: Any) -> Any:
    if isinstance(value, datetime) and value.tzinfo is None:
        return value.replace(tzinfo=timezone.utc)
    return value


def serialize_doc(document: dict[str, Any]) -> dict[str, Any]:
    """Convierte un documento BSON de MongoDB a un diccionario serializable por JSON."""
    serialized = dict(document)
    object_id = serialized.pop("_id", None)
    serialized["id"] = str(object_id) if object_id is not None else ""
    if "created_at" in serialized:
        serialized["created_at"] = _normalize_utc(serialized["created_at"])
    return serialized
