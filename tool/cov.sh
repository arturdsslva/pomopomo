#!/usr/bin/env bash
#
# Suíte + cobertura com porta de qualidade (T1-09, RNF-07).
# A política vive aqui mesmo: veja META e a lista EXCLUSOES abaixo.
#
# Uso:
#   ./tool/cov.sh               roda tudo; sai ≠ 0 abaixo da meta
#   ./tool/cov.sh --html        idem, e abre o relatório detalhado
#   ./tool/cov.sh --sem-porta   só relatório, sem falhar (útil durante o dev)

set -euo pipefail

PACOTE=pomopomo
META=100
HELPER=test/coverage_helper_test.dart

# Exclusões — cada marco remove as suas. Nada entra aqui sem justificativa.
EXCLUSOES=(
  'lib/main.dart'                                # bootstrap (permanente)
  'lib/ui/timer/timer.screen.dart'               # casca → sai no M2
  'lib/ui/history/history.screen.dart'           # casca → sai no M5
  'lib/ui/settings/settings.screen.dart'         # casca → sai no M6
  'lib/config/dependencies.dart'                 # vazio no M1 → sai no M2
  'lib/pomo_pomo_app.dart'                       # casca → sai com widget test
  'lib/config/routing/router.dart'               # casca → sai no M2
  'lib/domain/models/settings.model.dart'        # antecipado → sai no M6
  'lib/ui/core/placeholder_test.widget.dart'     # MORTO: remover, nao adiar
)

abrir_html=false
porta=true
for arg in "$@"; do
  case "$arg" in
    --html)      abrir_html=true ;;
    --sem-porta) porta=false ;;
    *) echo "argumento desconhecido: $arg" >&2; exit 2 ;;
  esac
done

command -v lcov >/dev/null || {
  echo "✗ lcov não encontrado — 'sudo apt install lcov' ou 'brew install lcov'" >&2
  exit 127
}

# lcov 2.x endurece o que o 1.x tolerava: padrão de --remove sem correspondência
# vira erro fatal (unused), e o relatório do Flutter não traz coverpoints de
# função (empty). As flags não existem no 1.x, então só entram quando a versão
# pede.
LCOV_FLAGS=""
if lcov --version 2>/dev/null | grep -qE 'version 2\.'; then
  LCOV_FLAGS="--ignore-errors unused,empty"
fi

# 1. Referências de todo o lib/ ----------------------------------------------
# Sem isto, arquivo que nenhum teste importa SOME do relatório em vez de contar
# 0% — e a meta de 100% se auto-satisfaria. Regenerado a cada rodada, então
# arquivo novo entra na conta sozinho.
{
  echo "// GERADO por tool/cov.sh — não editar à mão, não versionar."
  echo "// ignore_for_file: unused_import, directives_ordering"
  find lib -name '*.dart' | sort | sed "s|^lib/|import 'package:$PACOTE/|; s|\$|';|"
  echo "import 'package:flutter_test/flutter_test.dart';"
  echo
  echo "void main() => test('coverage helper', () => expect(true, isTrue));"
} > "$HELPER"

# 2. Suíte -------------------------------------------------------------------
flutter test --coverage

# 3. Exclusões ---------------------------------------------------------------
# shellcheck disable=SC2086  # expansão sem aspas de LCOV_FLAGS é intencional
lcov --remove coverage/lcov.info "${EXCLUSOES[@]}" -o coverage/lcov.info $LCOV_FLAGS

# 4. Relatório ---------------------------------------------------------------
genhtml coverage/lcov.info -o coverage/html --quiet
RESUMO=$(lcov --summary coverage/lcov.info 2>&1)
echo "$RESUMO"

ATUAL=$(echo "$RESUMO" | awk '/lines[.]*:/ { gsub(/%/, "", $2); print $2; exit }')
if [[ -z "$ATUAL" ]]; then
  echo "✗ não consegui ler a cobertura no resumo do lcov" >&2
  exit 1
fi

# 5. Porta de qualidade ------------------------------------------------------
falhou=false
if [[ "$porta" == false ]]; then
  echo "→ cobertura $ATUAL% (porta desligada)"
elif awk "BEGIN { exit !($ATUAL < $META) }"; then
  echo "✗ cobertura $ATUAL% abaixo da meta de $META% — veja coverage/html/index.html"
  falhou=true
else
  echo "✓ cobertura $ATUAL%"
fi

if [[ "$abrir_html" == true ]]; then
  if   command -v xdg-open >/dev/null; then xdg-open coverage/html/index.html
  elif command -v open     >/dev/null; then open coverage/html/index.html
  else echo "abra manualmente: coverage/html/index.html"
  fi
fi

[[ "$falhou" == true ]] && exit 1
exit 0