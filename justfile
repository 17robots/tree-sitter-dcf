set shell := ["bash", "-euo", "pipefail", "-c"]
ts := env('TS', 'tree-sitter')

generate:
    {{ts}} generate --abi 15

test:
    {{ts}} test
    {{ts}} parse --quiet test/highlight/*.dcf
