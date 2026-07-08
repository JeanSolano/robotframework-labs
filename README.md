# Robot Framework Labs

Proyecto de automatización de pruebas con **Robot Framework**, que incluye pruebas de
**API** (DummyJSON), pruebas de **UI** (SauceDemo con SeleniumLibrary), ejecución en
**paralelo con Pabot** e **integración continua con GitHub Actions**.

## 📁 Estructura del proyecto

```
robotframework-labs/
├── api/
│   └── 06_api_tests.robot          # Pruebas de API REST (DummyJSON)
├── ui/
│   ├── login_page.resource         # Keywords reutilizables (Page Object)
│   ├── 04_login.robot              # Login exitoso / bloqueado
│   └── 05_login_ddt.robot          # Login Data-Driven (Test Template)
├── basics/                         # Labs introductorios (1 a 3)
│   ├── 00_smoke_browser.robot
│   ├── 01_primer_test.robot
│   ├── 02_suite_basica.robot
│   └── 03_reto.robot
├── resultados/                     # Salida de las ejecuciones (output/log/report)
├── 07_regresion_completa.robot     # Suite integradora de regresión (API + UI)
├── .github/workflows/
│   └── robot-tests.yml             # Pipeline de CI (GitHub Actions)
├── requirements.txt                # Dependencias del proyecto
└── README.md
```

## ⚙️ Instalación

Requisitos: **Python 3.11+** y **Google Chrome** instalado (para las pruebas de UI).

```bash
# 1. Crear y activar un entorno virtual
python -m venv venv
# Windows:
venv\Scripts\activate
# Linux / macOS:
source venv/bin/activate

# 2. Instalar dependencias
pip install -r requirements.txt
```

> Selenium 4 incluye *Selenium Manager*, que descarga automáticamente el driver de
> Chrome; no hace falta instalar `chromedriver` manualmente.

## ▶️ Ejecución

### Ejecutar una suite individual
```bash
robot --outputdir resultados api                     # solo API
robot --outputdir resultados ui                      # solo UI
robot --outputdir resultados 07_regresion_completa.robot  # regresión
```

### Ejecución en paralelo con Pabot
```bash
pabot --processes 2 --outputdir resultados api ui
```

### Consolidar resultados con rebot
```bash
rebot --outputdir resultados --name "Suite Consolidada" resultados/output.xml
```

Los reportes se generan en `resultados/`:
- `report.html` — resumen visual de la ejecución.
- `log.html` — detalle paso a paso de cada keyword.
- `output.xml` — salida en XML (usada por `rebot`).

## 🏷️ Tags

La suite de regresión aplica el tag `regresion` a todos sus casos. Para ejecutar solo
esos casos:

```bash
robot --include regresion --outputdir resultados 07_regresion_completa.robot
```

## 🤖 Integración Continua (GitHub Actions)

El workflow [`robot-tests.yml`](.github/workflows/robot-tests.yml) se dispara en cada
`push` o `pull_request` a `main` y:

1. Instala Python 3.11 y las dependencias.
2. Ejecuta las pruebas de **API**.
3. Ejecuta la **suite de regresión** (API + UI en Chrome *headless*).
4. Consolida los resultados con `rebot`.
5. Publica la carpeta `resultados/` como artefacto descargable
   (**reporte-robot-framework**).

Las pruebas de UI usan Chrome en modo *headless* (`--headless=new`, `--no-sandbox`)
para poder ejecutarse en runners sin interfaz gráfica.

## 🧪 Tecnologías

| Herramienta | Uso |
|---|---|
| Robot Framework | Framework de automatización |
| RequestsLibrary | Pruebas de API REST |
| SeleniumLibrary | Pruebas de UI web |
| Pabot | Ejecución en paralelo |
| GitHub Actions | Integración continua |
