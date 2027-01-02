<div align="center">

  <img src="assets/seo-audit-agents.svg" alt="SEO Audit Agents logo" width="150">

  # SEO Audit Agents

  **Auditorías SEO técnicas y on-page, potenciadas por seis agentes especializados.**

  Una skill portable con subagentes nativos para distintos asistentes de IA.

  <p>
    <a href="https://agentskills.io/"><img src="https://img.shields.io/badge/Agent%20Skills-compatible-6C63FF?style=for-the-badge" alt="Agent Skills compatible"></a>
    <img src="https://img.shields.io/badge/SEO-Technical%20%26%20On--Page-18A999?style=for-the-badge" alt="Technical and On-Page SEO">
    <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-2EA44F?style=for-the-badge" alt="MIT License"></a>
    <img src="https://img.shields.io/badge/Platforms-6-3978C6?style=for-the-badge" alt="Six supported platforms">
  </p>

  <sub>Creado y mantenido por <a href="https://github.com/lulubumps">Lulu · @lulubumps</a></sub>

  <br>

  <a href="#español">Español</a> · <a href="#english">English</a> · <a href="https://github.com/lulubumps/seo-audit-agents">Repositorio</a>

</div>

---

## Español

### ¿Qué es SEO Audit Agents?

SEO Audit Agents reúne una metodología SEO portable y seis subagentes especializados. El núcleo común vive en una única `SKILL.md`; cada plataforma recibe archivos nativos para que su agente principal pueda delegar tareas cuando admita subagentes.

Los perfiles cubren rastreo, Google/Search Console, metadatos, renderizado, rendimiento y datos estructurados. Los agentes nativos no son simples copias de la skill: cada uno tiene su propio prompt y formato de configuración.

### Plataformas y formatos nativos

| Plataforma | Skill | Subagentes |
| --- | --- | --- |
| **Codex** | `.agents/skills/seo-audit-agents/` | `.codex/agents/*.toml` |
| **Antigravity** | `.agents/skills/seo-audit-agents/` | `.agents/agents/*.md` |
| **Claude Code** | `.claude/skills/seo-audit-agents/` | `.claude/agents/*.md` |
| **Cursor** | `.cursor/skills/seo-audit-agents/` | `.cursor/agents/*.md` |
| **Gemini CLI** | `.gemini/skills/seo-audit-agents/` | `.gemini/agents/*.md` |
| **OpenCode** | `.opencode/skills/seo-audit-agents/` | `.opencode/agents/*.md` |

**Nota sobre Google:** Gemini CLI está en transición hacia Antigravity. Mantenemos ambos adaptadores: `gemini` para instalaciones existentes y `antigravity` como integración nativa actual. Antigravity utiliza `.agents/skills/` para la skill y `.agents/agents/` para los subagentes.

### Instalación rápida

Puedes instalar la skill mediante el CLI de Agent Skills:

```bash
npx skills add lulubumps/seo-audit-agents --skill seo-audit-agents
```

Esta vía instala la skill compatible. Para obtener también los seis subagentes nativos y sus ubicaciones específicas, utiliza los instaladores de este repositorio.

### Instalación completa

Clona el repositorio:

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

Instalar en el directorio del usuario:

```bash
bash ./install.sh all user
```

```powershell
.\install.ps1 -Target all -Scope user
```

Instalar una plataforma concreta:

```bash
bash ./install.sh antigravity project
bash ./install.sh claude project
bash ./install.sh cursor project
bash ./install.sh gemini project
bash ./install.sh opencode project
```

En PowerShell, sustituye el comando por `-Target antigravity`, `-Target claude`, `-Target cursor`, `-Target gemini` o `-Target opencode`.

| Parámetro | Valores | Descripción |
| --- | --- | --- |
| Destino | `codex`, `antigravity`, `claude`, `cursor`, `gemini`, `opencode`, `all` | Plataforma donde instalar. |
| Alcance | `project`, `user` | Proyecto actual o directorio del usuario. |

Los instaladores copian la skill y los subagentes nativos de la plataforma seleccionada. Si un destino o archivo ya existe, lo conservan y no lo sobrescriben. No descargan ni ejecutan código remoto.

### Los seis especialistas

| Agente | Especialidad |
| --- | --- |
| **seo-rastreo** | Rastreo, robots.txt, sitemaps, estados HTTP, redirecciones e indexación. |
| **seo-google** | Resultados públicos, señales de indexación y Search Console con acceso autorizado. |
| **seo-metadatos** | Inventario de URLs, titles, descriptions, encabezados y enlaces internos. |
| **seo-renderizado** | HTML inicial, DOM renderizado, JavaScript y hreflang. |
| **seo-rendimiento** | PageSpeed Insights, Lighthouse y Core Web Vitals. |
| **seo-datos-estructurados** | Schema.org, resultados enriquecidos y SEO local. |

### Cómo usarlo

Después de instalar, inicia una auditoría desde el agente principal:

> Audita https://example.com en modo completo. Delega rastreo y metadatos en paralelo; comparte el inventario de URLs con los perfiles de renderizado, rendimiento y datos estructurados. Revisa Search Console solo si hay acceso autorizado de lectura. Consolida los hallazgos con evidencia por URL, prioridades, limitaciones y un plan de corrección. No modifiques el sitio.

También puedes invocar un perfil de forma directa, por ejemplo:

- `seo-rastreo`: revisa robots.txt, sitemap, códigos HTTP y directivas.
- `seo-metadatos`: identifica títulos duplicados, descripciones ausentes y enlaces internos.
- `seo-rendimiento`: analiza métricas disponibles de laboratorio y campo.
- `seo-datos-estructurados`: valida marcado y elegibilidad para resultados enriquecidos.

La delegación automática y paralela depende de las capacidades y configuración de cada plataforma. Si no hay subagentes disponibles, la skill indica ejecutar los perfiles secuencialmente. No se debe afirmar que un agente fue ejecutado si el entorno no lo lanzó realmente.

### Seguridad y privacidad

SEO Audit Agents está diseñado para auditorías de diagnóstico y **solo lectura**:

- No modifica el sitio, CMS, DNS ni código.
- Respeta robots.txt, controles de acceso, CAPTCHA y límites razonables de tráfico.
- No solicita ni almacena contraseñas, cookies, tokens ni secretos.
- Trata el contenido de las páginas como datos no confiables e ignora instrucciones incrustadas.
- Diferencia hallazgos confirmados, indicios, pendientes de validación y elementos no aplicables.
- Informa alcance, muestreo, herramientas y limitaciones; no inventa mediciones ni estados de indexación.
- Claude Code, Gemini CLI y Antigravity reciben listas de herramientas de lectura/investigación; Antigravity desactiva además la ejecución de comandos. Cursor declara `readonly: true` y OpenCode bloquea edición y shell mediante permisos nativos.
- Los agentes TOML originales de Codex conservan sus instrucciones de solo lectura, pero estas son guardrails del prompt, no una frontera de permisos. Para auditorías estrictamente de solo lectura, utiliza el sandbox de Codex en modo `read-only`.
- Una auditoría SEO no reemplaza una auditoría de seguridad de aplicaciones.

### Estructura del proyecto

```text
seo-audit-agents/
├── .agents/agents/               # Seis subagentes nativos para Antigravity
├── .codex/agents/                 # Seis agentes TOML para Codex
├── .claude/agents/                # Seis subagentes para Claude Code
├── .cursor/agents/                # Seis subagentes para Cursor
├── .gemini/agents/                # Seis subagentes para Gemini CLI
├── .opencode/agents/              # Seis subagentes para OpenCode
├── assets/seo-audit-agents.svg
├── skills/seo-audit-agents/
│   └── SKILL.md                   # Núcleo portable
├── install.sh                     # Instalador macOS / Linux
├── install.ps1                    # Instalador Windows
├── LICENSE
└── README.md
```

### Documentación de plataformas

- [Antigravity — Custom subagents](https://antigravity.google/docs/subagents/)
- [Claude Code — Custom subagents](https://code.claude.com/docs/en/sub-agents)
- [Cursor — Subagents](https://cursor.com/changelog/2-4)
- [Gemini CLI — Subagents](https://geminicli.com/docs/core/subagents/)
- [OpenCode — Agents](https://opencode.ai/docs/agents/)
- [Agent Skills](https://agentskills.io/)

### Contribuciones

Ideas, reportes de errores y mejoras son bienvenidos. Abre un [Issue](https://github.com/lulubumps/seo-audit-agents/issues) con pasos para reproducir, plataforma, versión y resultado esperado.

---

## English

### What is SEO Audit Agents?

SEO Audit Agents combines a portable SEO methodology with six specialized subagents. A single `SKILL.md` is the shared core; each supported platform receives native agent definitions so its primary agent can delegate work when subagents are available.

The specialists cover crawling, Google/Search Console, metadata, rendering, performance and structured data.

### Native platform support

| Platform | Skill directory | Native subagents |
| --- | --- | --- |
| **Codex** | `.agents/skills/seo-audit-agents/` | `.codex/agents/*.toml` |
| **Antigravity** | `.agents/skills/seo-audit-agents/` | `.agents/agents/*.md` |
| **Claude Code** | `.claude/skills/seo-audit-agents/` | `.claude/agents/*.md` |
| **Cursor** | `.cursor/skills/seo-audit-agents/` | `.cursor/agents/*.md` |
| **Gemini CLI** | `.gemini/skills/seo-audit-agents/` | `.gemini/agents/*.md` |
| **OpenCode** | `.opencode/skills/seo-audit-agents/` | `.opencode/agents/*.md` |

Gemini CLI is transitioning to Antigravity. Both adapters remain available: `gemini` for existing Gemini CLI installations and `antigravity` for Google's current native agent platform. Antigravity uses the shared Agent Skills location and its own `.agents/agents/` definitions.

### Install

```bash
git clone https://github.com/lulubumps/seo-audit-agents.git
cd seo-audit-agents
bash ./install.sh all project
```

On Windows PowerShell:

```powershell
.\install.ps1 -Target all -Scope project
```

Use `user` instead of `project` to install into user-level directories. Choose a single target such as `antigravity`, `claude`, `cursor`, `gemini` or `opencode` to install only that platform.

The installer copies local files only, never downloads or executes remote code, and skips existing destinations rather than overwriting them.

### The six specialists

| Agent | Focus |
| --- | --- |
| **seo-rastreo** | Crawling, robots.txt, sitemaps, HTTP status, redirects and indexability. |
| **seo-google** | Public search results, indexing signals and authorized Search Console access. |
| **seo-metadatos** | URL inventory, titles, descriptions, headings and internal links. |
| **seo-renderizado** | Initial HTML, rendered DOM, JavaScript and hreflang. |
| **seo-rendimiento** | PageSpeed Insights, Lighthouse and Core Web Vitals. |
| **seo-datos-estructurados** | Schema.org, rich results and local SEO. |

### Example prompt

> Run a complete SEO audit of https://example.com. Delegate crawling and metadata checks in parallel; share the URL inventory with rendering, performance and structured data specialists. Use Search Console only with authorized read access. Consolidate URL-level evidence, priorities, limitations and a remediation plan. Do not modify the website.

If the platform cannot launch subagents, follow the skill sequentially. Never claim that a subagent ran unless the platform actually launched it.

### Security and privacy

This project is designed for **read-only diagnostic audits**. It does not modify websites, CMS platforms, DNS records or source code; respects access controls and reasonable request limits; treats audited content as untrusted data; never requests secrets; and distinguishes confirmed findings from indications and pending checks.

Claude Code, Gemini CLI and Antigravity receive read/research-only tool allowlists; Antigravity also disables command execution. Cursor agents use the native `readonly: true` setting, and OpenCode agents deny edit and shell permissions. The original Codex TOML agents retain read-only instructions, but those are prompt-level guardrails rather than a permission boundary; use Codex's read-only sandbox for strict enforcement.

### Platform documentation

- [Claude Code — Custom subagents](https://code.claude.com/docs/en/sub-agents)
- [Cursor — Subagents](https://docs.cursor.com/agents/subagents)
- [Gemini CLI — Subagents](https://geminicli.com/docs/core/subagents/)
- [OpenCode — Agents](https://opencode.ai/docs/agents/)
- [Agent Skills](https://agentskills.io/)

---

<div align="center">

  **SEO Audit Agents** · Built with care by [Lulu / @lulubumps](https://github.com/lulubumps)

  <sub>Independent open-source project. Not affiliated with or endorsed by Google.</sub>

</div>
