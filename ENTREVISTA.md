# Guía de entrevista

## Arquitectura

El archivo `cotizacion.feature` describe seis comportamientos de negocio. Cucumber ejecuta las definiciones de pasos de `QuoteSteps` a través del motor de JUnit Platform. Los pasos coordinan pantallas y verifican resultados con aserciones. Los Page Objects concentran selectores y operaciones de cada pantalla. `Browser` gestiona Chrome y los hooks controlan su ciclo de vida por escenario.

Selenium WebDriver envía comandos a Chrome a través de ChromeDriver. Selenium Manager localiza una versión compatible cuando se crea `ChromeDriver`. La clase base de las páginas espera visibilidad para leer y que el control esté habilitado y visible antes de interactuar. El plan Silver tiene además una espera para confirmar que el radio quedó seleccionado. En demo, JavaScript resalta el control y una pausa configurable permite observarlo. Headless conserva las mismas esperas explícitas y ejecuta sin esa pausa.

## Pipeline y evidencias

GitHub Actions prepara Java 21, restaura la caché de Maven y ejecuta `make ci`. El script conserva el código de salida de las pruebas después de generar los reportes. Publica el resumen a través de `GITHUB_STEP_SUMMARY`. La carga del artefacto usa `if: always()`.

Cucumber registra los pasos en HTML y JSON, y exporta un caso por escenario en JUnit XML. Allure usa los eventos de Cucumber para construir su propia vista. Antes de cerrar Chrome, el hook de un escenario fallido intenta capturar la pantalla y adjuntarla al reporte, además de guardar el PNG. El stack trace ayuda a distinguir un fallo de aserción, un timeout y un problema de infraestructura.

## Preguntas probables

**¿Qué aporta Gherkin?** Una descripción ejecutable del flujo en términos de negocio. Las etiquetas permiten elegir casos según el objetivo de la ejecución.

**¿Por qué Page Object Model?** Si cambia el ID de un campo, se actualiza su página. El escenario puede seguir hablando de cargar un vehículo o seleccionar una cobertura.

**¿Por qué esperar una condición?** Una condición de visibilidad o selección vuelve a consultarse hasta cumplirse o agotar el timeout. Así la prueba se sincroniza con el estado real de la interfaz.

**¿Cómo aislás escenarios?** Cada uno inicia su propia sesión, con sus datos ficticios y sin depender de cookies ni del orden de los demás.

**¿Qué demuestra el E2E?** Que la aplicación procesa el flujo desde la elección de automóvil hasta la confirmación de envío. El criterio observable es el mensaje de la interfaz. Verificar entrega en un buzón requeriría otra integración.

**¿Cómo diagnosticarías un fallo intermitente?** Ubicaría el primer paso fallido en el HTML, compararía captura, mensaje y stack trace y comprobaría si el problema se reproduce en demo y headless.

## Demo en cinco minutos

1. **0:00–0:45**. Mostrá el escenario E2E en Gherkin y explicá el objetivo de cotizar un automóvil.
2. **0:45–2:30**. Ejecutá `make e2e`, explicá el resaltado y señalá los datos ficticios, Silver y la confirmación.
3. **2:30–3:30**. Abrí `make report` y mostrá los pasos y las duraciones en `summary.md`.
4. **3:30–4:15**. Abrí `make allure` para mostrar el detalle del escenario.
5. **4:15–5:00**. Mostrá el workflow y, si ya tenés una ejecución en GitHub, abrí su resumen y el artefacto.
