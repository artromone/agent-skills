---
name: ar-search
description: Use when locating code or documentation in a checkout, tracing callers or dependencies, finding a symbol's references before a rename, or connecting a documented rule to its implementation. Typical requests include “where is this handled?”, “who calls this?” and «найди все вхождения».
---

# Search a checkout

Choose the first lookup by the evidence the question needs. Scope it to the relevant worktree, service or directory. If you already have the file and line, read that section directly.

| What would answer the question? | First lookup |
|---|---|
| A literal, error message, config key, regex or every textual occurrence of a name | Use ripgrep (`rg -n -F` for literals, `rg -n` for regex). Limit the path and file type. Plain `grep -nF` is enough for one file or piped output. If `rg` is unavailable, use `git grep` for tracked files or scoped recursive grep for files on disk. |
| An implementation described by behavior, a similar example, or a document whose title is unknown | Ask Semble one focused question in the target checkout. Select code or docs as appropriate and open the best hit at its reported line. |
| How a function works, who calls it, what it calls, or what depends on it | Use CodeGraph in the indexed checkout. Query the symbol or call path. Qualify ambiguous names by file and distinguish production callers from tests when relevant. |
| An exact definition, language-resolved references, or a requested rename | Activate the target worktree in Serena. Resolve the symbol and inspect references. For a requested edit, use the language server's rename when supported and check the diff and relevant tests. |
| A system-wide relationship or a link from a requirement or design decision to code | Query the existing Graphify graph for the project. Follow the relevant document section and code location. Verify inferred edges there. Use CodeGraph if a specific execution path still needs tracing. |

For example, “find both names in the Go files” takes one command from the repo root:

```sh
rg -n -t go -F -e readID -e fieldID -- internal/
```

“Which production functions reach `readID` through `fieldID`?” needs the two call edges. Start with CodeGraph's callers for each symbol and inspect the call sites. A declaration, comment or same-named method can also match the text query.

Use an index that covers the requested revision. A shared graph built from main can orient you, but verify branch-specific answers in the ticket worktree, including uncommitted changes. If a matching index or language server is missing, use scoped text search and read the candidate definitions and calls. An empty index result is inconclusive when the language or files are outside its coverage.

Stop when the evidence answers the question. Add another tool only for a remaining gap. For a one-off lookup, prefer a local read over building a graph. When indexing is warranted, honor project ignores and skip dependency trees, generated output, other tools' indexes and secret files. Report the decisive file and line and any unresolved link.
