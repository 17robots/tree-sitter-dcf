# tree-sitter-dcf

Tree-sitter grammar (ABI 15) and highlight/fold/indent/locals queries for **DCF 0.4** configuration files (`.dcf`) and schema files (`.schema.dcf`).

- Spec & SDKs: [17robots/dcf](https://github.com/17robots/dcf)
- Generated with `tree-sitter 0.25.8` (pure `grammar.js`, zero external scanner)

## What is supported

- **DCF data files (`.dcf`):** bare words, quoted/raw/block strings with escape sequences, booleans, decimal/hex/octal/binary integers, floats, `duration` and `size` literals, dotted keys, inline/block tables, lists, `//` comments, and `//@schema` directives.
- **DCF 0.4 schema files (`.schema.dcf`):** `type` aliases, required-by-default rules and `?` optional keys, defaults, `min`/`max` limits, built-in `format` validators (`url`, `email`, `ip`, `ipv4`, `ipv6`, `host`, `hostport`, `semver`, `date`, `rfc3339`, `uuid`), scalar choices, tagged table unions (`{ ... } | { ... }` and `AliasA | AliasB`), `map (KEY) { VALUE }`, and `///` doc comments.
- **Queries:** `queries/highlights.scm`, `queries/folds.scm`, `queries/indents.scm`, `queries/locals.scm`.

## Development

```sh
tree-sitter generate --abi 15
tree-sitter test
```

## License

MIT
