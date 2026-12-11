#!/bin/bash

while IFS=: read -r user _ _ _ _ _ shell; do # _ para los huecos no usados
    echo "$user -> $shell"
done < /etc/passwd
