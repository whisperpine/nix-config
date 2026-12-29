#!/bin/sh

# Purpose: search an English word in Collins Dictionary
# Usage: sh path/to/fuzzel-dict.sh
# Dependencies: fuzzel, xdg-open, jq
# Date: 2025-12-26
# Author: Yusong

# Type the query.
query=$(fuzzel --dmenu --width 50 --lines 0 --prompt "󰺄  Collins Dictionary: ")

# Make sure the query isn't empty.
[ -z "$query" ] && exit

# URL encode the query.
encoded_query=$(printf '%s' "$query" | jq -sRr @uri)

# Open the browser.
xdg-open "https://www.collinsdictionary.com/dictionary/english/$encoded_query"
