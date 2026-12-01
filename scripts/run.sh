#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
mode=${1:?Indicá demo o ci}
tags=${2:-}
pause=${PAUSE_MS:-1000}
[[ "$mode" == demo || "$mode" == ci ]] || exit 2
[[ "$pause" =~ ^[0-9]+$ ]] || { echo 'PAUSE_MS debe ser un entero no negativo' >&2; exit 2; }

if [[ -d .tools/amazon-corretto-21.jdk/Contents/Home ]]; then
    export JAVA_HOME="$PWD/.tools/amazon-corretto-21.jdk/Contents/Home"
    export PATH="$JAVA_HOME/bin:$PATH"
fi
if [[ -x .tools/apache-maven-3.9.11/bin/mvn ]]; then
    export PATH="$PWD/.tools/apache-maven-3.9.11/bin:$PATH"
fi

mkdir -p reports
stamp=$(date -u +%Y-%m-%dT%H-%M-%SZ)
run=$(mktemp -d "$PWD/reports/$stamp.XXXXXX")
started=$(date -u +%Y-%m-%dT%H:%M:%SZ)
echo "Reportes: $run"

test_status=0
mvn -B -ntp test \
    "-Dqa.mode=$mode" "-Dqa.pause.ms=$pause" "-Dqa.run.dir=$run" \
    "-Dqa.base.url=${QA_BASE_URL:-https://sampleapp.tricentis.com/101/}" \
    "-Dcucumber.filter.tags=$tags" \
    "-Dcucumber.plugin=insurance.support.ConsoleLog,html:$run/cucumber.html,json:$run/cucumber.json,junit:$run/junit.xml,io.qameta.allure.cucumber7jvm.AllureCucumber7Jvm" \
    "-Dallure.results.directory=$run/allure-results" 2>&1 | tee "$run/maven.log" || test_status=$?

allure_status=0
if [[ -d "$run/allure-results" ]]; then
    allure_version=2.34.1
    allure_cli="$PWD/.allure/allure-$allure_version/bin/allure"
    if [[ ! -f "$allure_cli" ]]; then
        mvn -B -ntp allure:install "-Dreport.version=$allure_version" 2>&1 |
            tee "$run/allure.log" || allure_status=$?
    fi
    if [[ "$allure_status" == 0 ]]; then
        bash "$allure_cli" generate "$run/allure-results" --output "$run/allure" 2>&1 |
            tee -a "$run/allure.log" || allure_status=$?
    fi
    [[ -f "$run/allure/widgets/summary.json" ]] || allure_status=1
else
    allure_status=1
fi

python3 scripts/summary.py "$run" "$started" "$mode" "$test_status" "$allure_status"
if [[ -n "${GITHUB_STEP_SUMMARY:-}" ]]; then
    cat "$run/summary.md" >> "$GITHUB_STEP_SUMMARY"
fi
if [[ "$test_status" != 0 ]]; then
    exit "$test_status"
fi
exit "$allure_status"
