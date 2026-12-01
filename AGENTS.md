# kora_customs agent guide

## Boundary

`kora_customs` is a public, self-service cosmetic vehicle shop. It is not a
mechanic job, repair system, performance tuner, or vehicle garage. Keep engine,
brakes, transmission, suspension, armour, turbo, condition, fuel, ownership,
and vehicle state outside this resource.

The one exception is `Config.selfRepair`: an opt-out, paid self-service repair
for when no mechanic is on duty. The server counts on-duty mechanics, checks the
shop, seat, distance, cooldown and elapsed progress time, and charges before
the client fixes the vehicle. Keep it a fallback, not a mechanic feature set.

## Authority

The client may preview cosmetic changes, but checkout is authoritative on the
server. Re-resolve the shop, player, vehicle entity, routing bucket, plate,
model, ownership row, cosmetic allow-list, and price for every purchase. Never
persist a client-supplied complete vehicle-property blob. Merge only validated
cosmetic fields into the properties already stored by kora_core.

Charge before persistence and refund tax-free if persistence fails. Keep the
per-plate lock around both operations so two checkout requests cannot race.

## Tests

Pure validation, pricing, diff, and merge behavior lives in
`shared/catalog.lua` and is exercised by `.workspace/test/catalog.lua`. Run
`.workspace/test/run.sh` after changing the cosmetic contract or prices.

## Documentation

User-facing documentation lives in `.workspace/docs/` (Markdown, published via the Kora Docusaurus site, kora_docs_next). Read `.workspace/docs/index.md` first for an overview of features, configuration, commands, exports, events and database usage.

Docs layout: `.workspace/docs/index.md` (overview, features, documentation map), `.workspace/docs/installation.md` (install steps, manifest, dependencies, compatibility), `.workspace/docs/how-to-use.md` (player flow, checkout validation, catalog, rollback, repair, camera, horn), `.workspace/docs/commands.md` (commands, permissions), `.workspace/docs/api/` (`index.md` and `customs-api.md` for the client export), and topic pages `configuration.md`, `events.md` (callbacks and events), `database.md`, `ui.md`, `troubleshooting.md`, `development.md`. Update the page that owns the topic; do not add a duplicate page.

When you add, change, or remove a feature, config option, command, export, event, item, permission, or database table/column, update the matching page in `.workspace/docs/` in the same change. Keep docs accurate to the code; do not document behaviour that does not exist.

Docs rules: plain Markdown with `title`/`sidebar_position` front matter (no `id`/`slug`), relative links only between docs pages, assets inside `.workspace/docs/`, fenced code blocks with a language, and no raw `<`, `>`, `{`, `}` outside code (pages are parsed as MDX). The release version comes from `fxmanifest.lua`'s `version` field.

Docs live in `.workspace/docs/`, kora_qa scenarios in `.workspace/qa/` (`qa_feature '.workspace/qa/*.feature'`), internal notes in `.workspace/notes/`. Release notes live in `.workspace/patchnotes.md` and `.workspace/CHANGELOG.md`; the server version check is `server/kora_versioncheck.lua`, and the optional FFT hooks are `client/fft_hooks.lua` and `server/fft_hooks_server.lua` where present.

## Shared contribution standards

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md) before editing. Humans and agents follow
the same Kora standards and self-contained local Lua checks. Preserve the domain
constraints above and in module guides; record policy conflicts explicitly.

Copyright © 2026 Kora Framework (new contribution guidance).
