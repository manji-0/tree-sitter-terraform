; Block keywords
["resource" "data" "variable" "output" "module" "provider"
 "locals" "terraform" "moved" "import" "check"
 "removed" "ephemeral" "action"
 "run" "mock_provider" "variables"
 "override_resource" "override_data" "override_module"
 "component" "required_providers"
 "identity_token" "store" "deployment" "deployment_group"
 "orchestrate" "publish_output" "upstream_input"
 "list"] @keyword

; Template directives
["for" "endfor" "in" "if" "else" "endif"] @keyword.control

; Operators
["!" "*" "/" "%" "+" "-" ">" ">=" "<" "<=" "==" "!=" "&&" "||"] @operator
["?" ":" "=>"] @operator

; Punctuation
["{" "}" "[" "]" "(" ")"] @punctuation.bracket
["." ","] @punctuation.delimiter

; Literals
(numeric_lit) @number
(bool_lit) @boolean
(null_lit) @constant.builtin

; Comments
(comment) @comment

; Strings / templates
(string_lit) @string
(quoted_template) @string
(heredoc_template) @string
(heredoc_identifier) @label

; Interpolation marker (strip ~)
(strip_marker) @punctuation.special

; Identifiers
(identifier) @variable
(function_call (function_name) @function.call)
(attribute name: (identifier) @variable.member)

; Well-known variable prefixes
((variable_expr (identifier) @variable.builtin)
  (#any-of? @variable.builtin "var" "local" "module" "data" "path" "self" "each" "count"))

; Block types
(resource_block type: (string_lit) @type)
(resource_block name: (string_lit) @string.special)
(data_block type: (string_lit) @type)
(data_block name: (string_lit) @string.special)
(ephemeral_block type: (string_lit) @type)
(ephemeral_block name: (string_lit) @string.special)
(variable_block name: (string_lit) @variable.parameter)
(output_block name: (string_lit) @variable)
(module_block name: (string_lit) @module)
(provider_block name: (string_lit) @type)
(check_block name: (string_lit) @string.special)

; action / list / store / orchestrate blocks (type + name labels)
(action_block type: (string_lit) @type)
(action_block name: (string_lit) @string.special)
(list_block type: (string_lit) @type)
(list_block name: (string_lit) @string.special)
(store_block type: (string_lit) @type)
(store_block name: (string_lit) @string.special)
(orchestrate_block type: (string_lit) @type)
(orchestrate_block name: (string_lit) @string.special)

; name-only blocks
(run_block name: (string_lit) @string.special)
(mock_provider_block name: (string_lit) @type)
(component_block name: (string_lit) @module)
(identity_token_block name: (string_lit) @string.special)
(deployment_block name: (string_lit) @string.special)
(deployment_group_block name: (string_lit) @string.special)
(publish_output_block name: (string_lit) @variable)
(upstream_input_block name: (string_lit) @string.special)
