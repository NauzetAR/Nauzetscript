#!/bin/bash
echo "Usuarios del  el sistema"

while IFS=: read -r user pass uid gid comment home shell; do #IFS separadorse por :
    if [ "$uid" -ge 1000 ] && [ "$uid" -lt 65534 ]; then
        echo "Usuario: $user (UID: $uid)"
    fi
done < /etc/passwd
