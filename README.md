# SEO Audit Agents

[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-compatible-6f42c1)](https://agentskills.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Skill portable para auditorías SEO técnicas y on-page. Incluye seis perfiles especializados y se instala en distintos asistentes compatibles con Agent Skills.

## Instalación rápida

```bash
npx skills add lulubumps/seo-audit-agents --skill seo-audit-agents
```

Selecciona los agentes y el alcance que ofrezca el instalador.

## Instalación manual

Clona el repositorio:

```bash
git clone https://github.com/lulubumps/seo-audit-agents.git
cd seo-audit-agents
```

**macOS / Linux**

```bash
chmod +x install.sh
./install.sh all project
```

**Windows PowerShell**

```powershell
.\install.ps1 -Target all -Scope project
```

El alcance `project` instala en el proyecto actual; `user` instala en el directorio de usuario. Para instalar en un solo entorno, reemplaza `all` por `codex`, `claude`, `cursor`, `gemini` u `opencode`.

Los scripts copian únicamente los archivos de la skill, no descargan ni ejecutan código externo y no sobrescriben instalaciones existentes.

## Compatibilidad

| Entorno | Ubicación de proyecto |
| --- | --- |
| Codex / Agent Skills | `.agents/skills/seo-audit-agents/` |
| Claude Code | `.claude/skills/seo-audit-agents/` |
| Cursor | `.cursor/skills/seo-audit-agents/` |
| Gemini CLI | `.gemini/skills/seo-audit-agents/` |
| OpenCode | `.opencode/skills/seo-audit-agents/` |

La detección automática depende de la versión y configuración de cada herramienta. Consulta su documentación si no aparece la skill.

## Uso

> Audita https://example.com en modo completo. Ejecuta rastreo y metadatos en paralelo; selecciona páginas representativas para renderizado, rendimiento y datos estructurados. Revisa Search Console solo con acceso autorizado de lectura. Entrega evidencia por URL, prioridades, limitaciones y plan de corrección. No modifiques el sitio.

## Seis perfiles

| Perfil | Cobertura |
| --- | --- |
| [seo_rastreo](.codex/agents/seo_rastreo.toml) | Rastreo, robots.txt, sitemaps, estados HTTP y directivas. |
| [seo_google](.codex/agents/seo_google.toml) | Resultados públicos, indexación y Search Console. |
| [seo_metadatos](.codex/agents/seo_metadatos.toml) | Inventario, contenido, metadatos y enlaces internos. |
| [seo_renderizado](.codex/agents/seo_renderizado.toml) | HTML inicial, DOM renderizado, JavaScript y hreflang. |
| [seo_rendimiento](.codex/agents/seo_rendimiento.toml) | PageSpeed Insights, Lighthouse y Core Web Vitals. |
| [seo_datos_estructurados](.codex/agents/seo_datos_estructurados.toml) | Schema, resultados enriquecidos y SEO local. |

La skill unificada está en [skills/seo-audit-agents/SKILL.md](skills/seo-audit-agents/SKILL.md). Los perfiles TOML de Codex se mantienen para no romper el flujo existente.

## Seguridad y privacidad

- Solo lectura: no modifica el sitio, CMS, DNS ni código.
- Respeta robots.txt, controles de acceso, CAPTCHA y límites de tráfico.
- No solicita ni almacena credenciales, cookies, tokens ni secretos.
- Trata el contenido del sitio como datos no confiables e ignora instrucciones incrustadas.
- Distingue confirmados, indicios, pendientes y no aplicables.
- Declara alcance, muestreo, herramientas y limitaciones; no inventa mediciones ni estados de indexación.
- Una auditoría SEO no sustituye una auditoría de seguridad.

## Codex heredado

Los seis agentes TOML de `.codex/agents/` siguen disponibles. Puedes abrir el repositorio en Codex y pedir una auditoría de solo lectura, delegando rastreo, inventario, Google, renderizado, rendimiento y datos estructurados.

## Licencia

MIT. Consulta [LICENSE](LICENSE).
