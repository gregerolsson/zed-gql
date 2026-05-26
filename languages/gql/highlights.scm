; ── Comments ──────────────────────────────────────────────────────────────────
[
  (block_comment)
  (line_comment_solidus)
  (line_comment_minus)
] @comment

; ── Reserved & non-reserved keywords ──────────────────────────────────────────
; Every ci() invocation in the grammar is alias()-ed to its uppercase text, so
; the keyword surfaces in the parse tree as an anonymous string node that can
; be queried here. The user-typed casing is whatever they wrote; the alias
; name is the canonical uppercase form.
[
  "ACYCLIC" "ALL" "ALL_DIFFERENT" "AND" "ANY" "AS"
  "ASC" "ASCENDING" "AT" "BINDING" "BINDINGS" "BOTH"
  "BY" "CALL" "CASE" "CHARACTERISTICS" "CLOSE" "COMMIT"
  "CONNECTING" "COPY" "CREATE" "CURRENT_GRAPH" "CURRENT_PROPERTY_GRAPH" "CURRENT_SCHEMA"
  "DAY" "DELETE" "DESC" "DESCENDING" "DESTINATION" "DETACH"
  "DIFFERENT" "DIRECTED" "DISTINCT" "DROP" "EDGE" "EDGES"
  "ELEMENT" "ELSE" "END" "EXCEPT" "EXISTS" "FILTER"
  "FINISH" "FIRST" "FOR" "FROM" "GRAPH" "GROUP"
  "GROUPS" "HAVING" "HOME_GRAPH" "HOME_PROPERTY_GRAPH" "HOME_SCHEMA" "IF"
  "IMPLIES" "IN" "INSERT" "INTERSECT" "IS" "KEEP"
  "LABEL" "LABELED" "LAST" "LEADING" "LEFT" "LET"
  "LIKE" "LIMIT" "LOCAL" "MATCH" "MONTH" "NEXT"
  "NFC" "NFD" "NFKC" "NFKD" "NO" "NODE"
  "NODETACH" "NORMALIZED" "NOT" "NOTHING" "OF" "OFFSET"
  "ONLY" "OPTIONAL" "OR" "ORDER" "ORDINALITY" "OTHERWISE"
  "PARAMETER" "PARAMETERS" "PROPERTY" "PROPERTY_EXISTS" "READ" "RELATIONSHIP"
  "RELATIONSHIPS" "REMOVE" "REPEATABLE" "RESET" "RIGHT" "ROLLBACK"
  "SAME" "SCHEMA" "SECOND" "SELECT" "SESSION" "SESSION_USER"
  "SET" "SHORTEST" "SIMPLE" "SKIP" "SOURCE" "START"
  "TABLE" "THEN" "TO" "TRAIL" "TRAILING" "TRANSACTION"
  "TYPE" "TYPED" "UNDIRECTED" "UNION" "USE" "VALUE"
  "VARIABLE" "VERTEX" "WALK" "WHEN" "WHERE" "WITH"
  "WITHOUT" "WRITE" "XOR" "YEAR" "YIELD" "ZONE"
] @keyword

"RETURN" @keyword.return

; ── Built-in scalar / composite types ─────────────────────────────────────────
[
  "ARRAY" "BIG" "BIGINT" "BINARY" "BOOL" "BOOLEAN"
  "BYTES" "CHAR" "DATE" "DATETIME" "DEC" "DECIMAL"
  "DOUBLE" "DURATION" "FLOAT" "FLOAT128" "FLOAT16" "FLOAT256"
  "FLOAT32" "FLOAT64" "INT" "INT128" "INT16" "INT256"
  "INT32" "INT64" "INT8" "INTEGER" "INTEGER128" "INTEGER16"
  "INTEGER256" "INTEGER32" "INTEGER64" "INTEGER8" "LIST" "LOCAL_DATETIME"
  "LOCAL_TIME" "LOCAL_TIMESTAMP" "PATH" "PATHS" "PRECISION" "REAL"
  "RECORD" "SIGNED" "SMALL" "SMALLINT" "STRING" "TIME"
  "TIMESTAMP" "UBIGINT" "UINT" "UINT128" "UINT16" "UINT256"
  "UINT32" "UINT64" "UINT8" "UNSIGNED" "USMALLINT" "VARBINARY"
  "VARCHAR" "ZONED" "ZONED_DATETIME" "ZONED_TIME"
] @type.builtin

; ── Built-in functions ────────────────────────────────────────────────────────
[
  "ABS" "ACOS" "ASIN" "ATAN" "AVG" "BTRIM"
  "BYTE_LENGTH" "CARDINALITY" "CAST" "CEIL" "CEILING" "CHARACTER_LENGTH"
  "CHAR_LENGTH" "COALESCE" "COLLECT_LIST" "COS" "COSH" "COT"
  "COUNT" "CURRENT_DATE" "CURRENT_TIME" "CURRENT_TIMESTAMP" "DEGREES" "DURATION_BETWEEN"
  "ELEMENTS" "ELEMENT_ID" "EXP" "FLOOR" "LABELS" "LN"
  "LOG" "LOG10" "LOWER" "LTRIM" "MAX" "MIN"
  "MOD" "NORMALIZE" "NULLIF" "NULLS" "OCTET_LENGTH" "PATH_LENGTH"
  "PERCENTILE_CONT" "PERCENTILE_DISC" "POWER" "RADIANS" "REPLACE" "RTRIM"
  "SIN" "SINH" "SIZE" "SQRT" "STDDEV_POP" "STDDEV_SAMP"
  "SUM" "TAN" "TANH" "TRIM" "UPPER"
] @function.builtin

; ── Boolean & null literals (these are also @boolean / @constant.builtin via
; their wrapping named nodes, listed below; the string captures here exist so
; the tokens are colored consistently regardless of whether the parser uses
; the literal rule or sees the bare keyword) ──────────────────────────────────
[
  "TRUE" "FALSE" "UNKNOWN"
] @boolean

"NULL" @constant.builtin

; ── Comparison operators (named node wrapping =  <>  <  >  <=  >=) ────────────
(comp_op) @operator

; ── Other operators ───────────────────────────────────────────────────────────
[
  "="
  "+"
  "-"
  "*"
  "/"
  "%"
  "||"
  "&"
  "|"
  "!"
  "=>"
] @operator

; ── Edge / path connectors ────────────────────────────────────────────────────
[
  ; abbreviated edge patterns
  "->"
  "<-"
  "<->"
  "~"
  "~>"
  "<~"
  ; full edge bracket pairs
  "-["
  "]->"
  "]-"
  "<-["
  "~["
  "]~"
  "]~>"
  "<~["
  ; simplified path expression delimiters
  "-/"
  "/->"
  "/-"
  "~/"
  "/~>"
  "/~"
  "<-/"
  "<~/"
  "|+|"
  ".."
] @punctuation.special

; ── Brackets ──────────────────────────────────────────────────────────────────
[
  "(" ")"
  "[" "]"
  "{" "}"
] @punctuation.bracket

; ── Delimiters ────────────────────────────────────────────────────────────────
[
  ","
  "."
  ":"
  "::"
  "?"
] @punctuation.delimiter

; ── Parameter references ($name and $$name) ───────────────────────────────────
(general_parameter_reference) @variable.parameter
(substituted_parameter_reference) @variable.parameter

; ── Variables (element / binding / path variables) ────────────────────────────
(binding_variable) @variable
(subpath_variable) @variable

; ── Label, type, property, schema, graph, procedure, table names ──────────────
(label_name) @type
(node_type_name) @type
(edge_type_name) @type
(graph_type_name) @type
(property_name) @property
(field_name) @property
(graph_name) @namespace
(schema_name) @namespace
(binding_table_name) @namespace
(directory_name) @namespace
(procedure_name) @function

; ── Built-in function & type wrappers (named nodes — cover cases the
; per-keyword captures above can't reach, e.g. function NAMES contained in
; multi-word forms) ───────────────────────────────────────────────────────────
(general_set_function_type) @function.builtin
(trigonometric_function_name) @function.builtin
(predefined_type) @type.builtin

; ── String literals ───────────────────────────────────────────────────────────
(character_string_literal) @string
(byte_string_literal) @string

; ── Numeric literals (the parent wraps every concrete variant) ────────────────
(unsigned_numeric_literal) @number

; ── Boolean / null wrapper nodes (override the bare-keyword captures above) ───
(boolean_literal) @boolean
(null_literal) @constant.builtin

; ── Temporal and duration literals ────────────────────────────────────────────
(temporal_literal) @string.special
(duration_literal) @string.special
