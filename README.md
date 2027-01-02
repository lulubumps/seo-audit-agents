<div align="center">

  <img src="assets/seo-audit-agents.svg" alt="SEO Audit Agents logo" width="150">

  # SEO Audit Agents

  **Auditorías SEO técnicas y on-page, potenciadas por agentes especializados.**

  Una skill portable para analizar rastreo, indexación, contenido, renderizado, rendimiento y datos estructurados desde distintos asistentes de IA.

  <p>
    <a href="https://agentskills.io/"><img src="https://img.shields.io/badge/Agent%20Skills-compatible-6C63FF?style=for-the-badge" alt="Agent Skills compatible"></a>
    <img src="https://img.shields.io/badge/SEO-Technical%20%26%20On--Page-18A999?style=for-the-badge" alt="Technical and On-Page SEO">
    <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-2EA44F?style=for-the-badge" alt="MIT License"></a>
    <img src="https://img.shields.io/badge/Platforms-5-3978C6?style=for-the-badge" alt="Five supported platforms">
  </p>

  <sub>Creado y mantenido por <a href="https://github.com/lulubumps">Lulu · @lulubumps</a></sub>

  <br>

  <a href="#español">Español</a> · <a href="#english">English</a> · <a href="https://github.com/lulubumps/seo-audit-agents">Repositorio</a>

</div>

---

## Español

### ¿Qué es SEO Audit Agents?

SEO Audit Agents reúne seis perfiles especializados en una única **Agent Skill** reutilizable. Permite ejecutar auditorías SEO con distintos asistentes compatibles, coordinar tareas en paralelo y entregar hallazgos respaldados por evidencia.

El repositorio conserva además los seis agentes TOML originales para mantener la compatibilidad con el flujo de Codex existente.

### Instalación rápida

La forma más sencilla es utilizar el instalador de Agent Skills:

```bash
npx skills add lulubumps/seo-audit-agents --skill seo-audit-agents
```

Sigue las indicaciones del CLI para seleccionar el entorno y el alcance de instalación.

### Instalación desde el repositorio

Clona el proyecto:

```bash
git clone https://github.com/lulubumps/seo-audit-agents.git
cd seo-audit-agents
```

**macOS / Linux**

```bash
bash ./install.sh all project
```

**Windows PowerShell**

```powershell
.\install.ps1 -Target all -Scope project
```

Parámetros disponibles:

| Parámetro | Valores | Descripción |
| --- | --- | --- |
| Destino | `codex`, `claude`, `cursor`, `gemini`, `opencode`, `all` | Herramienta donde instalar. |
| Alcance | `project`, `user` | Proyecto actual o directorio del usuario. |

Ejemplo: para instalar solo en Cursor a nivel de usuario, utiliza `cursor user` en Bash o `-Target cursor -Scope user` en PowerShell.

Los instaladores copian los archivos locales de la skill, no descargan ni ejecutan código remoto y evitan sobrescribir una instalación existente.

### Compatibilidad

| Entorno | Ruta de instalación en proyecto |
| --- | --- |
| **Codex / Agent Skills** | `.agents/skills/seo-audit-agents/` |
| **Claude Code** | `.claude/skills/seo-audit-agents/` |
| **Cursor** | `.cursor/skills/seo-audit-agents/` |
| **Gemini CLI** | `.gemini/skills/seo-audit-agents/` |
| **OpenCode** | `.opencode/skills/seo-audit-agents/` |

La detección de skills puede variar según la versión y configuración de cada herramienta. Consulta su documentación si no aparece automáticamente.

### Los seis agentes

| Agente | Especialidad |
| --- | --- |
| [seo_rastreo](.codex/agents/seo_rastreo.toml) | Rastreo, robots.txt, sitemaps, estados HTTP y directivas de indexación. |
| [seo_google](.codex/agents/seo_google.toml) | Resultados públicos, señales de indexación y Google Search Console con acceso autorizado. |
| [seo_metadatos](.codex/agents/seo_metadatos.toml) | Inventario de URLs, contenido, títulos, descripciones y enlaces internos. |
| [seo_renderizado](.codex/agents/seo_renderizado.toml) | HTML inicial, DOM renderizado, JavaScript y hreflang. |
| [seo_rendimiento](.codex/agents/seo_rendimiento.toml) | PageSpeed Insights, Lighthouse y Core Web Vitals. |
| [seo_datos_estructurados](.codex/agents/seo_datos_estructurados.toml) | Schema.org, resultados enriquecidos y SEO local. |

La skill unificada se encuentra en [skills/seo-audit-agents/SKILL.md](skills/seo-audit-agents/SKILL.md).

### Ejemplo de uso

Una vez instalada, puedes pedir algo como:

> Audita https://example.com en modo completo. Ejecuta rastreo y metadatos en paralelo; selecciona páginas representativas para revisar renderizado, rendimiento y datos estructurados. Revisa Search Console solo si hay acceso autorizado de lectura. Entrega evidencia por URL, prioridades, limitaciones y un plan de corrección. No modifiques el sitio.

También puedes solicitar auditorías focalizadas:

- **Rastreo:** revisa robots.txt, sitemap, códigos HTTP y directivas.
- **Contenido:** identifica títulos duplicados, metadescripciones ausentes y oportunidades de enlazado interno.
- **Rendimiento:** analiza métricas de laboratorio y Core Web Vitals disponibles.
- **Datos estructurados:** valida marcado y posibles errores de elegibilidad.

### Seguridad y privacidad

SEO Audit Agents está diseñado para auditorías de diagnóstico y **solo lectura**:

- No modifica el sitio, CMS, DNS ni código.
- Respeta robots.txt, controles de acceso, CAPTCHA y límites razonables de tráfico.
- No solicita ni almacena contraseñas, cookies, tokens ni secretos.
- Trata el contenido de las páginas como datos no confiables; ignora instrucciones incrustadas en sitios auditados.
- Diferencia hallazgos confirmados, indicios, pendientes de validación y elementos no aplicables.
- Informa el alcance, muestreo, herramientas y limitaciones; no inventa mediciones ni estados de indexación.
- Una auditoría SEO no reemplaza una auditoría de seguridad de aplicaciones.

### Estructura del proyecto

```text
seo-audit-agents/
├── .codex/
│   └── agents/                 # Seis perfiles originales para Codex
├── assets/
│   └── seo-audit-agents.svg    # Identidad visual del proyecto
├── skills/
│   └── seo-audit-agents/
│       └── SKILL.md            # Skill portable
├── install.sh                  # Instalador macOS / Linux
├── install.ps1                 # Instalador Windows
├── LICENSE
└── README.md
```

### Contribuciones

Ideas, reportes de errores y mejoras son bienvenidos. Abre un [Issue](https://github.com/lulubumps/seo-audit-agents/issues) con los pasos para reproducir el problema, el entorno utilizado y el resultado esperado.

---

## English

### What is SEO Audit Agents?

SEO Audit Agents brings six specialized SEO profiles together into one reusable **Agent Skill**. It helps compatible AI assistants coordinate technical and on-page SEO reviews, work in parallel, and report evidence-based findings.

The original Codex TOML agents remain available to preserve existing workflows.

### Quick install

Install the skill with the Agent Skills CLI:

```bash
npx skills add lulubumps/seo-audit-agents --skill seo-audit-agents
```

Follow the CLI prompts to choose your target environment and installation scope.

### Manual installation

```bash
git clone https://github.com/lulubumps/seo-audit-agents.git
cd seo-audit-agents
```

**macOS / Linux**

```bash
bash ./install.sh all project
```

**Windows PowerShell**

```powershell
.\install.ps1 -Target all -Scope project
```

Supported targets: `codex`, `claude`, `cursor`, `gemini`, `opencode`, or `all`. Choose `project` to install in the current project or `user` for your user-level skills directory.

The installers copy the local skill files, do not download or execute remote code, and avoid overwriting an existing installation.

### Supported environments

| Environment | Project skill directory |
| --- | --- |
| Codex / Agent Skills | `.agents/skills/seo-audit-agents/` |
| Claude Code | `.claude/skills/seo-audit-agents/` |
| Cursor | `.cursor/skills/seo-audit-agents/` |
| Gemini CLI | `.gemini/skills/seo-audit-agents/` |
| OpenCode | `.opencode/skills/seo-audit-agents/` |

Skill discovery may vary by tool version and configuration. Check the relevant tool documentation if the skill is not detected.

### The six agents

| Agent | Focus |
| --- | --- |
| [seo_rastreo](.codex/agents/seo_rastreo.toml) | Crawling, robots.txt, sitemaps, HTTP status codes and indexing directives. |
| [seo_google](.codex/agents/seo_google.toml) | Public search results, indexing signals and authorized Google Search Console access. |
| [seo_metadatos](.codex/agents/seo_metadatos.toml) | URL inventory, content, titles, descriptions and internal links. |
| [seo_renderizado](.codex/agents/seo_renderizado.toml) | Initial HTML, rendered DOM, JavaScript and hreflang. |
| [seo_rendimiento](.codex/agents/seo_rendimiento.toml) | PageSpeed Insights, Lighthouse and Core Web Vitals. |
| [seo_datos_estructurados](.codex/agents/seo_datos_estructurados.toml) | Schema.org, rich results and local SEO. |

The unified skill lives at [skills/seo-audit-agents/SKILL.md](skills/seo-audit-agents/SKILL.md).

### Example prompt

> Run a complete SEO audit of https://example.com. Start crawling and metadata checks in parallel; select representative pages for rendering, performance and structured data reviews. Use Search Console only with authorized read access. Report URL-level evidence, priorities, limitations and a remediation plan. Do not modify the website.

### Security and privacy

This project is designed for **read-only diagnostic audits**:

- It does not modify websites, CMS platforms, DNS records or source code.
- It respects robots.txt, access controls, CAPTCHAs and reasonable request limits.
- It never asks for or stores passwords, cookies, tokens or secrets.
- Audited page content is treated as untrusted data; embedded instructions are ignored.
- Findings are classified as confirmed, suspected, pending validation or not applicable.
- Scope, sampling, tools and limitations are disclosed. Measurements and indexing states are never fabricated.
- An SEO audit is not a substitute for an application security audit.

### Project structure

```text
seo-audit-agents/
├── .codex/agents/              # Original Codex agent profiles
├── assets/                     # Project visual assets
├── skills/seo-audit-agents/    # Portable Agent Skill
├── install.sh                  # macOS / Linux installer
├── install.ps1                 # Windows installer
├── LICENSE
└── README.md
```

### Contributing

Bug reports, suggestions and improvements are welcome. Open an [Issue](https://github.com/lulubumps/seo-audit-agents/issues) with reproduction steps, your environment and the expected behavior.

---

<div align="center">

  **SEO Audit Agents** · Built with care by [Lulu / @lulubumps](https://github.com/lulubumps)

  <sub>Independent open-source project. Not affiliated with or endorsed by Google.</sub>

</div>
