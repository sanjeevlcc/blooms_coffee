
#!/bin/bash

# BLOOMS COFFEE WEBSITE TESTER
# Website availability and page monitoring

BASE="https://sanjeevlcc.github.io/blooms_coffee"
LOG="blooms_coffee_test.log"

PAGES=(
    "/"
    "/#home"
    "/#about"
    "/#menu"
    "/#origin"
    "/#experience"
    "/#gallery"
    "/#contact"
)

echo "======================================"
echo "       BLOOMS COFFEE TESTER"
echo "======================================"

echo "Started: $(date)" | tee -a "$LOG"

for PAGE in "${PAGES[@]}"
do
    URL="${BASE}${PAGE}"

    STATUS=$(curl -L -s -o /dev/null \
        -w "%{http_code}" \
        --max-time 20 "$BASE/")

    if [ "$STATUS" = "200" ]; then
        echo "[SUCCESS] $PAGE | HTTP $STATUS" \
            | tee -a "$LOG"
    else
        echo "[FAILED] $PAGE | HTTP $STATUS" \
            | tee -a "$LOG"
    fi

    sleep 2
done

echo "======================================"
echo "Website testing completed."
echo "Results saved in $LOG"
echo "======================================"
