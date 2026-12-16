"""Script reproducible para poblar MongoDB con los casos de éxito iniciales de Forja."""

from datetime import datetime, timezone

from pymongo.database import Database

from app.database import close_client, ensure_indexes, get_database
from app.models import PROJECTS_COLLECTION

SEED_PROJECTS = [
    {
        "slug": "sistema-gestion-comercial-b2b",
        "title": "Sistema de Gestión Comercial y Ventas B2B",
        "category": "Gestión y Ventas",
        "client_type": "Distribuidora Mayorista",
        "summary": (
            "Reemplazamos planillas dispersas por un panel unificado de pedidos, "
            "control de stock multi-depósito, listas de precios por cliente y "
            "seguimiento de cobranzas en tiempo real."
        ),
        "impact_metric": "-68% tiempo de carga de pedidos",
        "stack": ["FastAPI", "MongoDB", "Flutter Web", "Docker"],
        "featured": True,
        "created_at": datetime(2026, 2, 10, 14, 0, tzinfo=timezone.utc),
    },
    {
        "slug": "motor-automatizacion-conciliacion",
        "title": "Motor de Automatización y Conciliación Operativa",
        "category": "Automatización",
        "client_type": "Operador Logístico",
        "summary": (
            "Pipeline automatizado que ingesta comprobantes, cruza liquidaciones "
            "bancarias contra facturas emitidas y dispara alertas de desvíos "
            "contables sin intervención manual."
        ),
        "impact_metric": "140 hs/mes ahorradas en backoffice",
        "stack": ["Python", "FastAPI", "MongoDB", "Webhooks"],
        "featured": True,
        "created_at": datetime(2026, 4, 18, 16, 30, tzinfo=timezone.utc),
    },
    {
        "slug": "plataforma-web-portal-clientes",
        "title": "Plataforma Web de Portal y Autogestión de Clientes",
        "category": "Plataforma Web",
        "client_type": "Empresa de Servicios Técnicos",
        "summary": (
            "Portal web B2B con historial de órdenes de servicio, descarga de "
            "reportes técnicos en PDF, trazabilidad de SLA y notificaciones de "
            "estado en vivo para clientes corporativos."
        ),
        "impact_metric": "+42% adopción de autogestión",
        "stack": ["Flutter Web", "FastAPI", "MongoDB", "REST API"],
        "featured": True,
        "created_at": datetime(2026, 7, 5, 11, 15, tzinfo=timezone.utc),
    },
]


def seed_projects(db: Database) -> int:
    """Inserta o actualiza los proyectos semilla de forma idempotente."""
    ensure_indexes(db)
    for project in SEED_PROJECTS:
        db[PROJECTS_COLLECTION].update_one(
            {"slug": project["slug"]},
            {"$set": project},
            upsert=True,
        )
    return db[PROJECTS_COLLECTION].count_documents({})


def main() -> None:
    """Punto de entrada CLI para ejecutar el sembrado sobre MongoDB."""
    try:
        db = get_database()
        total = seed_projects(db)
        print(f"Seed completado correctamente. Proyectos en MongoDB: {total}")
    finally:
        close_client()


if __name__ == "__main__":
    main()
