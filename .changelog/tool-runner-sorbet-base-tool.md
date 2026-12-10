fix(tools): accept `Anthropic::BaseTool` instances in the Sorbet signature of `tool_runner`

The signature also accepts every tool type that `create` accepts.
