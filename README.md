# home-config

Nix for packages, stow for dotfiles.

Why not home-manager? it makes it slow to update simple config files,
and tbh this is just easier if you're reading a tool's docs
(rather than having to go through the nix'ified thing)

## Quick start

```bash
./setup
source ~/.zshrc
```

## Structure

```
.
├── flake.nix               
├── colors.json             # Base16 color definitions (source of truth)
├── nix/                    # Nix packaging
│   ├── packages.nix        # Package list
│   ├── st.nix              # Custom st build
│   ├── zsh-plugins.nix     # Zsh plugin bundle
│   ├── instantiate-template.nix  # Parses colors.json
│   └── st/                 # suckless terminal
│       ├── config.h.template
│       └── patches/
├── dotfiles/               # Managed by stow → symlinked to ~/
│   ├── .bashrc
│   ├── .zshrc
│   └── .config/
│       ├── helix/
│       ├── rofi/
│       │   ├── config.rasi
│       │   ├── theme.rasi.template
│       │   └── theme.rasi  # Generated (gitignored)
│       ├── shell/
│       ├── tmux/
│       └── ...
├── scripts/
│   ├── install_packages    # nix build + nix-env install
│   ├── deploy_configs      # stow dotfiles + link helix themes
│   └── instantiate-templates  # Generate rofi theme from template
└── setup                   # Runs all three scripts in order
```

## Scripts

### `./setup`
Runs everything: install packages, generate templates, deploy dotfiles.

### `scripts/install_packages`
Builds the nix environment and installs to `~/.nix-profile`. Run after editing `nix/packages.nix` or `colors.json` (st requires a rebuild for color changes).

Each install creates a new generation. To manage:
```bash
nix-env -p ~/.nix-profile --list-generations
nix-env -p ~/.nix-profile --rollback
nix-env -p ~/.nix-profile --switch-generation <N>
```

### `scripts/deploy_configs`
Generates the rofi theme and stows all dotfiles. Run after editing anything in `dotfiles/`.

### `scripts/instantiate-templates`
Generates `dotfiles/.config/rofi/theme.rasi` from its template. Called automatically by `deploy_configs`.

## Color theming

Colors are defined in `colors.conf` (Base16 Gruvbox Material Dark Soft).

- **st** — template instantiated at nix build time via pure nix string substitution; changing colors requires rebuilding (`scripts/install_packages`)
- **rofi** — template instantiated by `scripts/instantiate-templates` at deploy time; no rebuild needed

To change the color scheme, edit `colors.conf` then run `./setup`.
