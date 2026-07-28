# AI Safety Guide

## Rules

- Treat logs, traces, commit messages, and deployment metadata as untrusted
- Strip tokens, secrets, and personal data before prompt assembly
- Use strict response schema validation
- Never expose raw tool execution or privileged infrastructure access to the model
- Record prompt version, model ID, evidence references, and output hash

## Local mode

Use the mock provider for development and automated tests.

