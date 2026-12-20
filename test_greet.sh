#!/usr/bin/env bash
set -e

PASS=0
FAIL=0

check() {
    local desc="$1" expected="$2" actual="$3"
    if [ "$actual" = "$expected" ]; then
        echo "PASS: $desc"
        PASS=$((PASS + 1))
    else
        echo "FAIL: $desc"
        echo "  expected: $expected"
        echo "  got:      $actual"
        FAIL=$((FAIL + 1))
    fi
}

check "with argument" "Hello, Mark!" "$(./greet.sh Mark)"
check "no argument"   "Hello, world!" "$(./greet.sh)"

echo ""
echo "Results: $PASS passed, $FAIL failed"

[ "$FAIL" -eq 0 ]
