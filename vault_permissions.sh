#!/usr/bin/bash

VAULT_DIR="$HOME/secure_vault"

if [ ! -d "$VAULT_DIR" ]; then
    echo "Error: secure_vault directory does not exist."
    exit 1
fi

update_permission() {
    local file=$1
    local default_perm=$2

    ls -l "$file"
    read -p "Do you want to update the permission? (y/n): " choice

    if [ "$choice" = "y" ]; then
        read -p "Enter new permission: " perm
        chmod "$perm" "$file"
    elif [ -z "$choice" ] || [ "$choice" = "n" ]; then
        chmod "$default_perm" "$file"
    fi
}

update_permission "$VAULT_DIR/keys.txt" 600
update_permission "$VAULT_DIR/secrets.txt" 640
update_permission "$VAULT_DIR/logs.txt" 644

echo "Final file permissions:"
ls -l "$VAULT_DIR"

