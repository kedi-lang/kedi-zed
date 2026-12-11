; Generic captures first: tree-sitter queries are last-match-wins, so
; these broad rules must come before the specific node rules below,
; or they would override them.
[
  "auto"
  "optimize"
  "evolve"
  "agent"
  "adapter"
  "model"
  "fallback"
  "effort"
  "approval"
  "codemode"
  "history"
  "instructions"
  "mcp"
  "settings"
  "artifacts"
  "output"
  "subagent"
  "max_agents"
  "retries"
  "workflow"
  "mode"
  "tools"
  "profile"
  "capability"
  "defer"
  "use"
  "case"
  "data"
  "test_data"
  "metric"
  "if"
  "else"
  "loop"
  "task"
  "await"
  "session"
  "close"
  "send"
  "interrupt"
  "task_group"
  "process"
  "map"
  "judge"
  "question"
  "verdict"
  "threshold"
  "guards"
] @keyword

[
  "import"
  "export"
] @operator

"package" @keyword

[
  ":="
  "->"
  "|"
] @operator

(param "=" @operator)
(type_field "=" @operator)
(variable_init_stmt "=" @operator)
(variable_init_block_stmt "=" @operator)

[
  "<"
  ">"
  "```"
  "`"
] @punctuation.special

[
  "("
  ")"
  "["
  "]"
  ","
  ":"
  "*"
] @punctuation.delimiter

(procedure_def "@" @punctuation.special)
(validation_block "@" @punctuation.special)
(type_def "~" @punctuation.special)

; `=`, `~`, `@` and `=>` written in template text are text.
(plain_mark) @text.literal

(line_comment) @comment
(return_stmt "=" @keyword)
(return_block_stmt "=" @keyword)
(block_comment) @comment
(procedure_def
  body: (block
    . (block_comment) @variable))

(procedure_def
  name: (identifier) @function)

(type_def
  name: (identifier) @type)

(package_directive
  name: (identifier) @namespace)

(package_field
  name: (identifier) @property)

(package_field
  value: (package_plain_value) @text.literal)

(package_python_dependencies
  "python_dependencies" @property)

(package_kedi_dependencies
  "kedi_dependencies" @property)

(package_dependency
  value: (package_dependency_value) @text.literal)

(package_adapters
  "adapters" @property)

(package_models
  "models" @property)

(package_adapter
  name: (identifier) @namespace)

(module_import
  module: (module_path) @namespace)

(module_import_name
  name: (identifier) @variable)

(module_export_name
  name: (identifier) @variable)

(binding_target
  name: (identifier) @variable)

(assignment_stmt
  name: (identifier) @variable)

(assignment_block_stmt
  name: (identifier) @variable)

(loop_stmt
  binder: (identifier) @variable)

(task_stmt
  binder: (identifier) @variable
  subagent: (identifier) @label)

(await_stmt
  binder: (identifier) @variable)

(await_stmt
  handle: (identifier) @variable)

(send_stmt
  handle: (identifier) @variable)

(param
  name: (identifier) @variable.parameter)

(type_field
  name: (identifier) @property)

(type_ref
  name: (identifier) @type)

(type_apply
  name: (identifier) @type)

(type_number) @number

(type_ellipsis) @constant

(validation_block
  kw: (validation_keyword) @keyword
  procedure: (identifier) @function)

(test_case
  name: (identifier) @label)

(eval_data
  name: (identifier) @label)

(eval_test_data
  name: (identifier) @label)

(eval_metric
  name: (identifier) @label)

(eval_metric
  dataset: (identifier) @variable)

(optimize_directive
  name: (identifier) @label)

(evolve_directive
  name: (identifier) @label)

(profile_directive
  name: (identifier) @label)

(capability_directive
  name: (identifier) @label)

(defer_directive value: ["true" "false"] @constant)

(subagent_directive
  name: (identifier) @label)

(max_agents_directive
  value: (positive_integer) @number)

(retries_directive
  value: (non_negative_integer) @number)

(tool_reference) @function

(workflow_directive
  "workflow" @keyword
  value: (identifier) @constant)
(workflow_mode_directive
  value: (identifier) @constant)
(workflow_tools_directive
  name: (identifier) @function)
(workflow_tool_name
  name: (identifier) @function)

(history_directive
  "history" @keyword
  value: (history_plain_value) @text.literal)

(history_directive "history" @keyword)

(history_field
  name: (identifier) @property)

(history_field
  value: (settings_plain_value) @text.literal)

(history_field
  value: (inline_python_expr) @embedded)

(hooks_directive
  ">" @operator)

(hooks_directive "hooks" @keyword)

(hooks_plain_value) @constant

(hooks_field
  name: (identifier) @property)

(hooks_field
  value: (inline_python_expr) @embedded)

(skills_directive
  ">" @operator)

(skills_directive "skills" @keyword)

(skills_plain_value) @constant

(skills_field
  name: (identifier) @property)

(skills_field
  value: (settings_plain_value) @text.literal)

(skills_field
  value: (inline_python_expr) @embedded)

(codemode_directive
  ">" @operator)

(codemode_directive "codemode" @keyword)

(codemode_plain_value) @constant

(codemode_field
  name: (identifier) @property)

(codemode_field
  value: (settings_plain_value) @text.literal)

(codemode_field
  value: (inline_python_expr) @embedded)

(codemode_preload_tools_field
  name: (identifier) @property)

(codemode_preload_tools_field
  value: (settings_plain_value) @text.literal)

(codemode_preload_tools_field
  value: (inline_python_expr) @embedded)

(codemode_preload_tool_name
  value: (codemode_tool_name) @text.literal)

(tool_directive "tool" @keyword)

(tool_field
  name: (identifier) @property)

(tool_field
  value: (tool_plain_value) @text.literal)

(tool_retry_on "retry_on" @property)

(tool_exception_name
  name: (identifier) @type)

(requires_directive "requires" @keyword)
(budget_directive "budget" @keyword)
(show_stmt "show" @keyword)

(requires_directive
  name: (identifier) @constant)

(requirement_name
  name: (identifier) @constant)

(budget_field
  name: (identifier) @property)

(budget_field
  value: (budget_integer) @number)

(use_directive
  name: (identifier) @label)

(use_tool_name
  name: (identifier) @function)

(use_tool_backtick
  name: (identifier) @function)

(mcp_field
  name: (identifier) @property)

(settings_field
  name: (identifier) @property)

(artifacts_field
  name: (identifier) @property)

(model_directive
  value: (model_plain_value) @text.literal)

(model_directive
  value: (inline_python_expr) @embedded)

(directive_value) @text.literal
(fallback_directive
  value: (inline_python_expr) @embedded)
(fallback_entry
  value: (inline_python_expr) @embedded)

(effort_directive
  value: (effort_plain_value) @text.literal)

(effort_directive
  value: (inline_python_expr) @embedded)

(approval_directive
  value: (approval_plain_value) @text.literal)

(approval_directive
  value: (inline_python_expr) @embedded)

(mcp_field
  value: (mcp_plain_value) @text.literal)

(mcp_field
  value: (inline_python_expr) @embedded)

(settings_field
  value: (settings_plain_value) @text.literal)

(settings_field
  value: (inline_python_expr) @embedded)

(artifacts_field
  value: (artifacts_plain_value) @text.literal)

(artifacts_field
  value: (inline_python_expr) @embedded)

(artifacts_field
  name: (identifier) @_query_artifacts
  value: (artifacts_plain_value) @constant
  (#eq? @_query_artifacts "query_artifacts"))

(input_segment
  name: (identifier) @variable)

(system_angle_segment) @variable

(call_segment
  name: (identifier) @function)

(reference_segment
  name: (identifier) @variable)

(reference_call
  name: (identifier) @function)

(reference_segment ["<<" ">>"] @punctuation.special)

(output_segment
  name: (identifier) @variable)

(text_segment) @text.literal
(condition_text_segment) @text.literal
(type_string) @text.literal
(python_code) @embedded
(python_inline_body) @embedded

(agent_directive
  value: (adapter_plain_value) @label)

(agent_directive
  !value
  body: (agent_body
    (agent_field
      name: (identifier) @label)))

(agent_directive
  value: (adapter_plain_value)
  body: (agent_body
    (agent_field
      name: (identifier) @property)))

(agent_section
  name: (identifier) @property)

(agent_section_body
  (agent_field
    name: (identifier) @property))

(agent_field
  value: (agent_command_plain_value) @text.literal)

(agent_field
  value: (inline_python_expr) @embedded)

(adapter_directive
  value: (adapter_plain_value) @label)

(adapter_directive
  value: (inline_python_expr) @embedded)

(template_block_stmt
  ">>" @keyword)

(raw_invoke_stmt
  "<<" @keyword)

(judge_directive name: (identifier) @function)
(verdict_directive scale: (identifier) @type)
(verdict_level name: (verdict_level_name) @constant)
(threshold_directive value: (threshold_plain_value) @constant)
(guards_field name: (identifier) @property)
(guards_field value: (identifier) @function)
