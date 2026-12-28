# Notice

`openapi.json` in this folder is Chargebee's description of its API, version 2 with product catalog 2.0, copied from
https://github.com/chargebee/openapi at commit `c839114bd09dcbe907c62e914059a2015442ad9b` (committed 15 December 2026),
where it is `spec/chargebee_api_v2_pc_v2_spec.json`. It was copied on 28 December 2026; it was then still the newest
version there. It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged from that commit.

The file was not changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. Where they follow Chargebee's own client,
that is https://github.com/chargebee/chargebee-python at commit `4176e1e1daef48555f7f452caf36637a2de40b39`, in
`chargebee/`.

| Correction | Source |
|---|---|
| the servers are `https://{site}.chargebee.com/api/v2`, and `grow`, `ingest` and `file-ingest` below the site for the calls that state them; a test site is a site whose name ends in `-test` | the description's own servers |
| fields such as `meta_data`, `metadata` and `exemption_details` go as one text of JSON | `jsonKeys` of `models/*/operations.py`, and `util.py` |
| the same fields within an object, as `billing_address[additional_information]`, are a text the caller writes | the same |
| a free-form object or list that the client does not name, as `browser_details`, goes as JSON too | the description states no fields for it |
| lists in a request without `deepObject` are numbered, as `coupon_ids[0]` | `util.py` |

`x-lists` is no correction: it names the calls that give a page `list`.
