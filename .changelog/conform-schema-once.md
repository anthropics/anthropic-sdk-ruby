perf(helpers): conform a model class's output schema once

The schema sent for a model class given as `output_config[:format]`, or as the deprecated `output_format`, is now exactly what `Model.to_json_schema` returns.
A class that overrides `to_json_schema` has its result sent as returned.
A schema that a second pass used to change again is sent after one pass: that takes a structural keyword written by hand, such as `all_of:` or `type:` in a field's options, or a field type of your own.
