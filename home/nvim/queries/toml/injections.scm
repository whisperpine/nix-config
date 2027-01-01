; extends

; Shell scripts in [tasks.<name>] and [hooks.<name>] tables.
(table
  (dotted_key
    . (bare_key) @_section)
  (pair
    (bare_key) @_key
    (string
      ["\"" "'"]) @injection.content)
  (#any-of? @_section "tasks" "hooks")
  (#eq? @_key "run")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 1 0 -1))

(table
  (dotted_key
    . (bare_key) @_section)
  (pair
    (bare_key) @_key
    (string
      ["\"\"\"" "'''"]) @injection.content)
  (#any-of? @_section "tasks" "hooks")
  (#eq? @_key "run")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 3 0 -3))

(table
  (dotted_key
    . (bare_key) @_section)
  (pair
    (bare_key) @_key
    (array
      (string
        ["\"" "'"]) @injection.content))
  (#any-of? @_section "tasks" "hooks")
  (#eq? @_key "run")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 1 0 -1))

(table
  (dotted_key
    . (bare_key) @_section)
  (pair
    (bare_key) @_key
    (array
      (string
        ["\"\"\"" "'''"]) @injection.content))
  (#any-of? @_section "tasks" "hooks")
  (#eq? @_key "run")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 3 0 -3))

; Shell scripts in the shorthand [hooks] table, e.g. enter = "...".
(table
  (bare_key) @_section
  (pair
    (bare_key)
    (string
      ["\"" "'"]) @injection.content)
  (#eq? @_section "hooks")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 1 0 -1))

(table
  (bare_key) @_section
  (pair
    (bare_key)
    (string
      ["\"\"\"" "'''"]) @injection.content)
  (#eq? @_section "hooks")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 3 0 -3))

(table
  (bare_key) @_section
  (pair
    (bare_key)
    (array
      (string
        ["\"" "'"]) @injection.content))
  (#eq? @_section "hooks")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 1 0 -1))

(table
  (bare_key) @_section
  (pair
    (bare_key)
    (array
      (string
        ["\"\"\"" "'''"]) @injection.content))
  (#eq? @_section "hooks")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 3 0 -3))

; Shell scripts in [[watch_files]] array-of-tables entries.
(table_array_element
  (bare_key) @_section
  (pair
    (bare_key) @_key
    (string
      ["\"" "'"]) @injection.content)
  (#eq? @_section "watch_files")
  (#eq? @_key "run")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 1 0 -1))

(table_array_element
  (bare_key) @_section
  (pair
    (bare_key) @_key
    (string
      ["\"\"\"" "'''"]) @injection.content)
  (#eq? @_section "watch_files")
  (#eq? @_key "run")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 3 0 -3))

(table_array_element
  (bare_key) @_section
  (pair
    (bare_key) @_key
    (array
      (string
        ["\"" "'"]) @injection.content))
  (#eq? @_section "watch_files")
  (#eq? @_key "run")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 1 0 -1))

(table_array_element
  (bare_key) @_section
  (pair
    (bare_key) @_key
    (array
      (string
        ["\"\"\"" "'''"]) @injection.content))
  (#eq? @_section "watch_files")
  (#eq? @_key "run")
  (#set! injection.language "bash")
  (#offset! @injection.content 0 3 0 -3))
