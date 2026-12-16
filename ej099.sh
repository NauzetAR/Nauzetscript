#!/bin/bash

fichero_auth="${1:-/var/log/auth.log}"

if [ ! -f "$fichero_auth" ]; then
    echo "Error: no se encuentra el fichero '$fichero_auth'."
    exit 1
fi

fallos=$(grep -i "failed password" "$fichero_auth")

echo "=== Top 5 usuarios con intentos fallidos ==="
echo "$fallos" | awk '
/for invalid user / { print $11; next }
/for / { print $9 }
' | sort | uniq -c | sort -nr | head -n 5

echo ""
echo "=== Top 5 IPs con intentos fallidos ==="
echo "$fallos" | awk '
/for invalid user / { print $13; next }
/from / { print $11 }
' | sort | uniq -c | sort -nr | head -n 5
