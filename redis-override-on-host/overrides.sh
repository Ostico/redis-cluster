#!/usr/bin/env sh

if [[ -f "/mnt/vm/overcommit_memory" ]]; then
    echo "File /mnt/vm/overcommit_memory exists."
else
    mkdir -p "/mnt/vm/"
    echo "Directory /mnt/vm/ created."
fi

if [[ -f "/mnt/mm/transparent_hugepage/enabled" ]]; then
    echo "File /mnt/mm/transparent_hugepage/enabled exists."
else
    mkdir -p "/mnt/mm/transparent_hugepage/"
    echo "Directory /mnt/mm/transparent_hugepage/ created."
fi

echo 1 > /mnt/vm/overcommit_memory
echo "never" > /mnt/mm/transparent_hugepage/enabled