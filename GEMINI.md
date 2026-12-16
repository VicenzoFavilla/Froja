# GEMINI.md — Reglas y Convenciones del Proyecto Forja

Este repositorio corresponde a la plataforma web y servicios de **Forja**, un estudio de desarrollo de software full stack enfocado en construir soluciones reales, funcionales y a medida para impulsar ingresos y procesos de negocio.

---

## 1. Principios de Comunicación y Copy (Voz de Marca)
- **Tono:** Directo, técnico, práctico y sin rodeos. Hablamos como un creador práctico que entrega resultados concretos.
- **Idioma:** Todo el contenido orientado al usuario final en la interfaz debe redactarse en español claro y profesional.
- **Qué hacer:** Priorizar mensajes concretos orientados a negocio, métricas verificables y claridad operativa.
- **Qué evitar:** Jerga corporativa vacía, promesas genéricas, relleno comercial o tecnicismos innecesarios frente al cliente.

---

## 2. Sistema de Diseño e Identidad Visual
Toda interfaz construida en `frontend/` debe respetar estrictamente esta paleta de alto contraste inspirada en un estudio oscuro de desarrollo:

### Paleta de Colores
- **Fondo principal (`background`):** `#0B1120` (Fondo Estudio Oscuro)
- **Superficies / Tarjetas (`surface`):** `#111827` con bordes sutiles en `#1E293B`
- **Color primario (`primary`):** `#0EA5E9` (Azul Celeste Tech — botones principales, enlaces activos, focos e iconos clave)
- **Color de acento (`accent`):** `#10B981` (Verde Código — badges de estado, métricas de impacto, confirmaciones de éxito y llamadas a la acción secundarias)
- **Texto principal (`secondary`):** `#FFFFFF` (Blanco Puro — títulos y lectura de alto contraste)
- **Texto secundario (`muted`):** `#94A3B8` (Gris pizarra claro — párrafos de apoyo y metadatos)

### Tipografía (Google Fonts)
- **Títulos y encabezados (`heading`):** `Space Grotesk`
- **Cuerpo de texto (`body`):** `Plus Jakarta Sans`
- **Código, etiquetas técnicas y métricas (`accent`):** `JetBrains Mono`

### Reglas de UI y Composición
- Mantener composiciones limpias, ordenadas y con abundante espacio negativo (aire visual).
- Priorizar bordes nítidos, jerarquía tipográfica clara y componentes funcionales.
- **Prohibido:** Usar colores cálidos o pastel, degradados ruidosos, adornos visuales sin función o efectos que reduzcan el contraste tecnológico.

---

## 3. Arquitectura del Workspace

El proyecto está dividido en dos módulos independientes dentro de la raíz:

```text
/
├── GEMINI.md
├── backend/                  # API REST en Python + FastAPI
│   ├── app/
│   │   ├── main.py           # Punto de entrada, middlewares y CORS
│   │   ├── database.py       # Configuración SQLAlchemy (SQLite / PostgreSQL vía DATABASE_URL)
│   │   ├── models.py         # Modelos ORM
│   │   ├── schemas.py        # Esquemas de validación Pydantic
│   │   └── routers/          # Endpoints modulares (projects, leads, health)
│   ├── tests/                # Tests automatizados con pytest + TestClient
│   ├── seed.py               # Datos iniciales reproducibles
│   └── requirements.txt
└── frontend/                 # Aplicación Web en Flutter
    ├── lib/
    │   ├── main.dart
    │   ├── theme/            # Tokens de color y tipografía (ForjaTheme)
    │   ├── models/           # Modelos de datos Dart
    │   ├── services/         # Cliente HTTP hacia FastAPI
    │   ├── widgets/          # Componentes reutilizables (Navbar, TerminalCard, etc.)
    │   └── sections/         # Secciones de la landing / vistas
    └── pubspec.yaml