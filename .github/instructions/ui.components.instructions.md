---
# .github/instructions/ui.components.instructions.md
# name: identifier shown in the Custom Instructions UI
name: ui-components
# description: UI component and props conventions for this path
description: "UI component guidance for React files"
# applyTo: glob pattern that determines which files are automatically matched
applyTo: src/components/**/*.tsx
---

Prefer typed props and explicit interface declarations for React components.
Prefer memoization for expensive UI components.
Avoid inline styles unless used for theme overrides.
When writing JSX, prefer semantic HTML tags first.
