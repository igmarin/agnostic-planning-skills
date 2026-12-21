# Profile model

`profiles.json` lists the skills installed together. `foundation` is inherited by each stack profile. `ruby-rails-rust` extends `ruby-rails` and adds Rust, for people who use both stacks on one computer.

Work follows one path: `intake` turns a ticket into acceptance criteria, `heads-down` builds them test-first on a branch, and `ship-gate` proves them and opens a draft PR. `heads-down` and `ship-gate` load the stack baseline nearest the changed files, if installed (`rails-baseline`, `ruby-baseline`, `rust-essentials`, or `elixir-essentials`). Other skills are on-demand cards loaded when the task or diff matches.

Source repositories remain authoritative. `scripts/install-profile.py` copies one profile into `~/.agents/skills` by default; do not edit installed copies. Codex, Pi, and Kilo support this shared Agent Skills location. Other tools may need a separate install path. The installer tracks the active set, preserves unrelated skills, and archives the old profile when switching. Directories that agents read themselves are outside its scope. `directory.json` remains each repository's skill registry.
