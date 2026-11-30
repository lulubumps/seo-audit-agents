# SEO Audit Agents

Tres instrucciones reutilizables para auditar el rastreo, la indexación en Google y los metadatos de un sitio. Se pueden usar por separado o delegar en tres subagentes desde una herramienta que permita coordinarlos.

## Uso

1. Indica la URL del sitio y, si existe, el acceso autorizado de lectura a Google Search Console.
2. Encarga los roles A y C en paralelo. Comparte su inventario de URLs prioritarias con el rol B para completar la verificación por página.
3. Consolida los resultados en una tabla por URL. Contrasta discrepancias y conserva los enlaces a las fuentes.

Todos los roles trabajan en modo de solo lectura. Limita las solicitudes al sitio auditado, respeta los controles de acceso y pausa ante límites de tráfico. Distingue observaciones directas, indicios y comprobaciones pendientes. Usa ejemplos ficticios al compartir el proyecto y omite credenciales, tokens y datos de cuentas.

## A. Rastreo y sitemaps

> Revisa la accesibilidad de las URLs públicas del sitio indicado. Lee robots.txt y comprueba qué reglas se aplican a Googlebot y a las páginas prioritarias. Localiza los sitemaps publicados, verifica HTTP y XML, recorre los índices y deduplica las URLs. Si el inventario es muy grande, declara el tamaño y el criterio de muestreo. Comprueba estados HTTP, redirecciones, cabeceras X-Robots-Tag y meta robots o googlebot. Separa las directivas del XML de las directivas de las páginas listadas. Señala redirecciones, errores, páginas de prueba y discrepancias entre sitemap, navegación y canónicas. Devuelve URL, evidencia, cobertura y limitaciones.

## B. Google y Search Console

> Comprueba la aparición pública del dominio y de las URLs prioritarias en Google. Anota las consultas y los resultados observados. Trata site: como indicio. Usa una sesión autorizada para revisar las propiedades accesibles en Search Console, el informe Sitemaps y la Inspección de URLs. Registra propiedad y alcance, estado y última lectura del sitemap, veredicto de indexación y canónica de Google por página cuando estén disponibles. Diferencia un sitemap publicado del envío y la lectura registrados. Una metaetiqueta o TXT ausente deja abierta la posibilidad de otros métodos o cuentas. Declara los datos pendientes cuando falte acceso y detén la interacción ante CAPTCHA o autenticación. Mantén la revisión en modo de solo lectura.

## C. Inventario y metadatos

> Identifica las páginas prioritarias a partir de la navegación, los objetivos del sitio y los sitemaps. Lee los títulos HTML, meta descripciones y canónicas declaradas de las páginas públicas. Registra valores exactos, duplicados, ausencias, redirecciones y discrepancias entre versiones cuando sean observables. Separa los metadatos publicados de los títulos y fragmentos que muestra Google. Devuelve una tabla por URL e indica el alcance real de la revisión.

## Informe final

Incluye fecha, dominio, cobertura, resultados del rastreo y del sitemap, propiedad de Search Console consultada, y una tabla con estado HTTP, directivas, canónica, título, descripción, presencia pública e indexación confirmada. Añade los hallazgos más importantes con su evidencia y especifica qué quedó pendiente.
