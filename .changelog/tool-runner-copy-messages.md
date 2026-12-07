fix(tools): copy the caller's messages array in the tool runner

The array you pass as `messages` no longer gains the run's tool calls and results. Read them from `runner.params[:messages]`.
