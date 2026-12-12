# Changelog

## 0.2.1 (2026-12-12)

### Added

- Heading indicators moved to the sign column (gitsigns area), with the per-level glyph shown in the gutter instead of on the heading.
- `scripts/make-starter.sh` derives the [YoruNeovim-starter](https://github.com/ae-orlando/YoruNeovim-starter) GitHub template from this repository.

### Changed

- Markdown folding now uses LazyVim's default fold settings; the markdown profile no longer overrides `foldmethod`, `foldexpr`, or `foldcolumn`.
- `#` markers on headings are concealed, so heading text starts at the left margin.
- The notes layer (`lua/config/notes.lua`) is now optional: configs without it start cleanly, and doc images resolve from the buffer's directory.

### Removed

- Heading bands and custom fold text; headings and closed folds use the default render-markdown display again.
- Exercise and evidence pickers from the note book.

### Fixed

- Snacks picker borders are visible again when transparency is enabled.
- README try-first install cloned into `yoru-nvim` but launched `NVIM_APPNAME=yoru`; the prefix now matches the clone directory.

## 0.2.0 (2026-11-23)

### Added

- Heading bands: full-width, per-level backgrounds derived in OKLCH, with equal perceived strength across levels.
- Closed-fold text: icon, title, and hidden line count instead of a bare fold marker.
- Lab scaffolding (`:New lab`) with track, id and prerequisite prompts.
- Markdown and Obsidian image embeds render in floats using the editor background.
- Markdown reading profile: line numbers, cursorline, and fold settings follow editor globals.
- Markdown-oxide LSP and HTML/CSS language tooling.
- Rust language tooling and taskwarrior-backed task capture.
- Vault commands, journal, concept, evidence, and review note templates.
- CI: formatting, unit, and integration checks.

### Changed

- Markdown folds stay open by default (`foldlevel=99`); fold on demand only.
- Heading markers restored alongside the bands.
- README rewritten in a direct, concise style.

### Fixed

- LSP name typo (`masson.lua` → markdown-oxide).
- Automatic linting disabled to reduce editor noise.
- Diagnostic squiggles silenced by default.
- JSON trailing commas removed from tooling config.

## 0.1.0

First stable release with language tooling and better syntax highlighting distinction.
