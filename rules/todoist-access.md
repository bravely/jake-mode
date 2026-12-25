# Reaching Todoist

A session reaches my Todoist one of two ways, and which it has depends on where it runs. Try both before saying Todoist is unavailable.

- **Connector first.** When the session has Todoist connector tools, use them.
- **Otherwise the `td` CLI.** With no connector, look for `td` the way `add-todoist-task` does, since a plain `command -v td` can miss one that is installed. When it is there, use it. The `todoist-cli` skill has the commands, and `td <command> --help` covers a machine where that skill is missing. A cloud session loads this rule but has no `td`.
- **Neither:** keep the running list `add-todoist-task` describes, and say so when you start it.
- **The route changes the tool, not the protocol.** Whichever route carries it, `add-todoist-task` decides how a task is worded, and `todoist-inbox-management` decides what gets captured and how a recurring task is moved.
