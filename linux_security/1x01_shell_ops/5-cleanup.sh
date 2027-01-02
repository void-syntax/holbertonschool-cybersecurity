#!/bin/bash
while IFS= read -r u; do [ -z "$u" ] && continue; if id "$u" &>/dev/null; then usermod -L "$u" &>/dev/null; echo "User $u locked"; else echo "User $u not found"; fi; done < "$1"
