---
name: hello-tom
description: Test skill for the hello-tom plugin. Use when the user types /hello-tom or asks to say hello to Tom.
---

# hello-tom

A test skill. It runs a bundled script and shows the output.

## Steps

1. Run the script. Pass the user's name as the first argument, or nothing for the default:

   ```bash
   bash "${CLAUDE_SKILL_DIR}/scripts/hello.sh" [name]
   ```

2. Show the script output to the user as-is.
