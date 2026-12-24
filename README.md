# Leonix documentation site

Source for the Leonix documentation at `https://leonix-dev.github.io`, built with [DocFX](https://dotnet.github.io/docx/).

- `index.md`, `docs/`, `toc.yml`: the home page, cross-product guides and navigation.
- `docfx.json`: DocFX configuration. It extracts the API reference from the XML documentation of the product source
  projects, and includes the Markdown guides from each product's `docs/` folder.
- `scripts/prepare-content.sh`: copies the product `docs/` folders into `content/`. The copies are not committed.
- `.github/workflows/docs.yml`: checks out the product repositories into `repos/`, prepares the content, runs
  `docfx metadata` and `docfx build`, and deploys `_site` to GitHub Pages.

## Build locally

Requirements: .NET 10 SDK, DocFX 2.82 (`dotnet tool install -g docfx --version 2.82.0`), and clones of the product
repositories at `repos/dbrelay`, `repos/onceguard` and `repos/hookshield` (the HookShield clone with its submodules).

```bash
./scripts/prepare-content.sh
docfx metadata docfx.json
docfx build docfx.json
# open _site/index.html
```

Set `DBRELAY_DIR`, `ONCEGUARD_DIR` and `HOOKSHIELD_DIR` to read the guides from other folders. The API metadata still
uses `repos/`.

Part of [Leonix](https://github.com/Manish-1kumar). MIT licensed.
