# Notice

`Tests/Fixtures/openapi.json` is Chargebee's own description, 520 operations, copied unchanged from [chargebee/openapi](https://github.com/chargebee/openapi/blob/c839114bd09dcbe907c62e914059a2015442ad9b/spec/chargebee_api_v2_pc_v2_spec.json). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Chargebee, which neither makes nor endorses it.

The generated code follows Chargebee's own client where the description differs from it: see `Tests/Fixtures/NOTICE.md`. `swift run --traits Generator "Chargebee Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.
