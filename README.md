# insurance-qa-automation

Suite funcional de UI para cotizaciones de seguro de automóvil en [Tricentis Vehicle Insurance](https://sampleapp.tricentis.com/101/). Usa Java 21, Selenium WebDriver y Selenium Manager, Cucumber con Gherkin en español, JUnit 5, Maven y Allure. El envío usa una dirección reservada de ejemplo y valida la confirmación de la aplicación.

## Ejecutar en macOS ARM64

Se necesitan Java 21, Maven, Google Chrome, Python 3 y Make. Confirmá las versiones con `java -version` y `mvn -version`. Si Java y Maven están en `.tools/` con la estructura de Amazon Corretto 21 y Maven 3.9.11, el script los usa automáticamente. De lo contrario usa el entorno de la terminal. Selenium Manager resuelve ChromeDriver al crear la primera sesión. La primera ejecución requiere acceso a Tricentis, Maven Central y a las descargas de ChromeDriver.

| Comando | Ejecución |
| --- | --- |
| `make demo` | Suite completa en Chrome visible y maximizado |
| `make e2e` | Cotización completa en Chrome visible |
| `make smoke` | Escenarios `@smoke` en headless |
| `make regression` | Escenarios `@regression` en headless |
| `make ci` | Suite completa en headless, sin pausas visuales |
| `make report` | Último HTML de Cucumber disponible |
| `make allure` | Último Allure disponible servido localmente. Cerrá con Ctrl+C |

`PAUSE_MS=300 make e2e` cambia la pausa visual. `QA_BASE_URL` permite configurar la URL base y `ALLURE_PORT` el puerto local de Allure.

## Cobertura

| Escenario | Verificación |
| --- | --- |
| Datos del vehículo | Marca seleccionada y acceso al formulario del asegurado |
| Potencia obligatoria | Mensaje para un campo vacío |
| Potencia inválida | Mensaje de rango al ingresar 2001 kW |
| Datos del asegurado | Nombre ingresado y acceso al formulario del producto |
| Cobertura Silver | Opción seleccionada y prima positiva |
| Cotización E2E | Confirmación de envío de principio a fin |

Cada escenario abre su propio Chrome. Los Page Objects encapsulan los selectores y operaciones, las definiciones de pasos contienen las aserciones y los hooks administran la sesión y las evidencias.

## Reportes

Cada comando de pruebas crea una carpeta independiente en `reports/` con fecha y hora UTC más un sufijo único. `summary.md` organiza conteos y duraciones, `cucumber.html` permite inspeccionar los pasos y `cucumber.json` y `junit.xml` se pueden consumir desde otras herramientas. Allure queda en `allure/index.html` y sus datos en `allure-results/`. Cuando falla un escenario con una sesión de Chrome activa, el hook intenta adjuntar el PNG y dejarlo también en `screenshots/`. Los logs incluyen los errores de Maven y la generación de Allure.

## Conectar a GitHub Actions

El workflow se dispara al subir cambios a `main`, al abrir o actualizar un pull request a `main` y manualmente en **Actions → Insurance QA → Run workflow**. Usa Temurin 21, caché de Maven y Chrome del runner. Un error de pruebas hace fallar el job. La carpeta de reportes se publica como artefacto aunque falle el comando de pruebas.

La copia local ya tiene un commit en `main`. Para publicar y disparar el primer run, instalá [GitHub CLI para macOS](https://github.com/cli/cli#installation) y ejecutá desde la carpeta del proyecto. El inicio de sesión se completa en el navegador.

```bash
gh auth login --hostname github.com --git-protocol https --web
gh auth setup-git
gh repo create EnzoEduardoBruno/insurance-qa-automation --private --source=. --remote=origin --push
gh run list --workflow qa.yml --branch main
```

Si el repositorio ya existe vacío, reemplazá `gh repo create` por estos dos comandos.

```bash
git remote add origin https://github.com/EnzoEduardoBruno/insurance-qa-automation.git
git push -u origin main
```

El push dispara el workflow. Usá el ID de `gh run list` con `gh run watch ID --exit-status` o abrí **Actions → Insurance QA** en GitHub para revisar la ejecución, el resumen y el ZIP de **Artifacts**.
