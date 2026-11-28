# Verify the deployed version before blaming inputs

## Identify what is actually invoked

- Find the config value, alias, qualifier or routing rule that selects the deployed build for the invocation in question.

- Read the deployed version, checksum or build date from the provider console or API rather than from the repository.

- Record the invoked version beside the repository version so the comparison stays explicit.

## Compare the deployed build with the repository

- Download or inspect the deployed code package for the invoked version when the provider allows it.

- Search the deployed package for the feature, field or behaviour the diagnosis depends on.

- Treat a missing feature in the deployed build as the prime suspect when the repository has it and the deployed build does not.

- Treat a field the deployed build does not recognise as silently ignored when its parser applies defaults, and do not expect an error to surface.

## Rule out the inputs only after the version check

- Verify the source files or inputs independently before calling them faulty, for example by checking their streams, duration or content.

- Keep the first diagnosis provisional until the deployed version check and the input check agree.

- State which version produced the faulty output in your reply, and name the fix as pointing the invocation at the correct version when that is the cause.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Re-run the same inputs on the correct deployed version and compare the output before asking the user to regenerate or replace source files.

- Ask the user which version, alias or environment produced the output when the invocation path is not visible from the config.
