# Arch Linux Configuration Repository

## Purpose
This repository serves as a centralized location to replicate the Arch Linux system configuration. All changes made to the base system must be documented here to facilitate reproduction in future installations.

## Repository Structure

```
arch-config/
├── AGENTS.md             # Rules and context for the agent
├── init.sh               # Master setup script
├── scripts/
│   ├── install-packages.sh  # Package installation
│   └── setup-shell.sh       # zsh/oh-my-zsh/starship setup
├── sync-to-repo.sh          # Tool to sync configs to repo
├── config/               # Application configurations
│   ├── hypr/             # Hyprland (Wayland compositor)
│   ├── waybar/           # Status bar
│   ├── dunst/            # Notification daemon
│   ├── walker/           # Application launcher
│   ├── wlogout/          # Lock screen
│   └── ghostty/          # Terminal emulator
├── dotfiles/             # Home-directory dotfiles synced from the system
└── system/               # System configurations (pacman.conf, etc.)
```

---

## Fundamental Rules

### 1. AGENTS.md Must Be Updated
- **Whenever the setup changes, AGENTS.md must be updated** - This includes:
  - New configs added to sync-to-repo.sh
  - New scripts created
  - Changes to any existing scripts
  - Any change that affects the reproducibility of the system
- Exception: do not update `AGENTS.md` when only adding or removing packages in `scripts/install-packages.sh`

### 2. Documentation Required
- **All system changes must be documented here** - This includes:
  - Configuration files modified
  - Environment variables changes
  - Services/systemd changes
  - Shell configurations (.bashrc, .zshrc, etc.)
  - Kernel or bootloader changes

### 3. Package Management
- All packages are managed in `scripts/install-packages.sh`
- Use `yay` for the package installation flow
- `yay` is a required prerequisite before running `init.sh`
- Package list should be idempotent (safe to run multiple times)

### 4. Configuration Sync
- Use `./sync-to-repo.sh` to sync configs from `~/.config/` to `config/`
- The sync list in `sync-to-repo.sh` defines what gets synced
- Home-directory dotfiles such as `.zshrc` are synced into `dotfiles/`
- `config/walker/config.toml` controls launcher behavior such as hidden quick-activation buttons and action hints
- Run this tool manually after making config changes

### 5. Security
- Never expose or log secrets, keys, passwords
- Use `.gitignore` to exclude: `.env`, `credentials.json`, SSH keys, etc.
- Configurations must be publicly shareable

---

## Scripts

### init.sh
Master setup script that runs all installation steps, including shell setup.

```bash
./init.sh
```

### scripts/install-packages.sh
Installs all required packages using `yay`. Idempotent - safe to run multiple times.

### scripts/setup-shell.sh
Configures the default shell as `zsh`.

### sync-to-repo.sh
Tool to sync current configs from `~/.config/` and selected home-directory dotfiles to the repo. Run this after making config changes on the system.

---

## Workflow

### When installing a new package:
1. Add package to `scripts/install-packages.sh` in the PACKAGES array

### When changing shell setup:
1. Update `scripts/setup-shell.sh`
2. Sync shell dotfiles from `$HOME` into `dotfiles/` manually when needed
3. Sync application config from `~/.config/` into `config/` manually when needed
4. Update AGENTS.md

### When syncing configs:
1. Make config changes on the system
2. Run `./sync-to-repo.sh` to sync to repo
3. Verify changes with git diff

### When adding a new config to sync:
1. Add directory name to `SYNC_LIST` in `sync-to-repo.sh`
2. Run `./sync-to-repo.sh`
3. Update AGENTS.md

---

## Code Conventions

- **Comments**: Add ONLY when necessary to understand non-obvious behavior
- **Style**: Maintain consistency with existing files of the same type
- **Naming**: snake_case for configuration files, matching original names

---

## Useful Commands

```bash
# Run full setup
./init.sh

# Sync configs to repo
./sync-to-repo.sh

# List explicitly installed packages
pacman -Qe

# List foreign packages (AUR)
pacman -Qm
```

---

## Additional Notes

- This repository must allow reproducing exactly the current working environment
- Keep the repository updated with every significant system change
- Before making significant changes, verify that everything is documented

---

## Language

All documentation, configuration, and comments must be in **ENGLISH**.
