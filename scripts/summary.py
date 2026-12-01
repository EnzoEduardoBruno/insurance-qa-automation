import sys
import xml.etree.ElementTree as ET
from pathlib import Path

run, started, mode, test_exit, allure_exit = sys.argv[1:]
folder = Path(run)
lines = [
    "# Cotización de seguros",
    "",
    f"- Inicio (UTC) `{started}`",
    f"- Modo `{mode}`",
    f"- Código de salida de Maven `{test_exit}`",
    f"- Código de generación de Allure `{allure_exit}`",
]
xml_report = folder / "junit.xml"
if xml_report.is_file():
    scenarios = ET.parse(xml_report).findall(".//testcase")
    failed = sum(case.find("failure") is not None or case.find("error") is not None for case in scenarios)
    skipped = sum(case.find("skipped") is not None for case in scenarios)
    lines.extend([
        f"- Escenarios: {len(scenarios)}",
        f"- Exitosos: {len(scenarios) - failed - skipped}",
        f"- Fallidos: {failed}",
        f"- Omitidos: {skipped}",
        "",
        "| Escenario | Resultado | Segundos |",
        "| --- | --- | ---: |",
    ])
    for case in scenarios:
        if case.find("failure") is not None or case.find("error") is not None:
            status = "Fallido"
        elif case.find("skipped") is not None:
            status = "Omitido"
        else:
            status = "Exitoso"
        name = case.attrib["name"].replace("|", r"\|")
        lines.append(f"| {name} | {status} | {case.attrib.get('time', '—')} |")
else:
    lines.extend(["", "No se generó JUnit XML. Consultá `maven.log`."])

summary = "\n".join(lines) + "\n"
(folder / "summary.md").write_text(summary, encoding="utf-8")
print(summary)
