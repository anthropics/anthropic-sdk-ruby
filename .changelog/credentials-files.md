refactor(credentials): read credential and config files through the internal file system module

A profile name may now contain any character that a file name may, such as a leading dot, and a credentials file may be a symlink.
A credentials file is now refused if its group or other users can access it in any way, or if it belongs to another user who is not root.
A config file or `active_config` is now refused if other users can change it, or if it belongs to another user who is not root.
`Anthropic::Client.new` raises `ConfigurationError` for one that it would use, the default profile's included.
Writing a credentials file no longer changes the mode of a directory that already exists.
Any file system error on an identity token file now raises `ConfigurationError`.
