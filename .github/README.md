# goon/nixos 

<div align="center">
<img src="./assets/nix.png" width="100px">
<br></br>

![NixOS](https://img.shields.io/badge/NixOS-unstable-blue?style=for-the-badge&logo=nixos&logoColor=white&labelColor=%231e1e2e&color=%23cba6f7)
[![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge&labelColor=%231e1e2e&color=%23cba6f7)](/LICENSE)
![Stars](https://img.shields.io/github/stars/goon/nixos?style=for-the-badge&labelColor=%231e1e2e&color=%23cba6f7)
![Commits](https://img.shields.io/github/commit-activity/m/goon/nixos?style=for-the-badge&labelColor=%231e1e2e&color=%23cba6c7)

<p align="center"><img src="https://raw.githubusercontent.com/catppuccin/catppuccin/main/assets/footers/gray0_ctp_on_line.svg?sanitize=true" /></p>
</div>

Another **blazingly mid** nix configuration with an overengineered dendritic architecture built on **flakes** and **home manager** , powered by **Hyprland**, and held together by hopes, dreams and vibes.

> [!CAUTION]
> This configuration is shared for reference and inspiration, **NOT** adoption.
>
> - This configuration is constantly evolving. It is prone to drastic, **breaking** changes.
> - Features may be partially implemented or entirely broken.
> - The README and documentation will often be outdated.
> - I provide **no guarantees** of stability or support.


## Table of Contents

- [Screenshots](#screenshots)
- [Structure](#structure)
- [Modules](#modules)
- [Formatting](#formatting)
- [Deployment](#deployment)
- [Credits](#credits)
- [License](#license)

## Screenshots 

<div align="center">

![preview](assets/goonix.png)

</div>

## Structure 

- `flake.nix` & `flake.lock` — Define the entry points and locks dependencies. 
- `hosts/` —  Contains host specific configuration.
- `formatter.nix` — treefmt configuration.
- `modules/` — Contains nix and home manager modules.
- `bootstrap.sh` — Fresh-install script; run `./bootstrap.sh` from the repo root. Generic helper scripts (`cheat`, `colors`, `notify`) live in the separate `goon/scripts` repo, consumed here as a flake input.
- Wallpapers live in the separate `goon/walls` repo, consumed as a flake input and linked to `~/pictures/walls`.

## Modules 

- `modules/apps` — Software Configurations
- `modules/core` — Bedrock
- `modules/hardware` — Hardware Configurations
- `modules/session` — Environment Configurations

### Modules

Most module files are plain NixOS modules with their Home Manager half, if any, colocated in the same file via `home-manager.users.${username}`:

```nix
{ pkgs, username, ... }: {
  services.example.enable = true;
  home-manager.users.${username} = { programs.example.settings = { ... }; };
}
```

Hosts import modules explicitly by path; there is no automatic discovery. `modules/core/` is always-on bedrock, imported for every host by `flake.nix`'s `mkHost`. Modules coordinate through imports, not options — there are no custom options; e.g. `modules/session/hyprland.nix` imports `wayland.nix`.

Conventions:

- Argument sets on one line: `_: {` when nothing is needed, else `{ pkgs, ... }: {`. (`modules/core/shell.nix` is the exception: nixfmt expands its nested `let`.)
- Home Manager half assigned to `home-manager.users.${username}` as a plain attrset when it needs no Home Manager arguments, else a one-line `{ config, ... }: {`. Either way it closes over the outer NixOS arguments (`pkgs`, `inputs`, …); modules touching Home Manager take `username` as an argument.
- Import lists grouped (hardware/session/apps) and alphabetical within each group.

Hosts are the dashboards: `hosts/<hostname>/default.nix` lists the modules it imports by path, plus host-specific deltas. `flake.nix`'s `mkHost` assembles each host from a hostname and username (see the calls at the bottom of `flake.nix`). Custom packages in `pkgs/` are exposed by name through an overlay in `flake.nix`.

### Globals

Shared values (terminal, fonts, default apps) are defined centrally as a plain attrset in `modules/globals.nix` and passed to both NixOS and Home Manager modules as `globals` (unrelated to `vim.globals.*` inside `modules/apps/nvf.nix`).

## Formatting 

The code quality and formatting is enforced via [**treefmt-nix**](https://github.com/numtide/treefmt-nix), utilising three tools. 

- [`nixfmt`](https://github.com/NixOS/nixfmt) — The formatter enforcing the RFC 166 standard, ensuring consistent whitespace, line breaks and attribute ordering. 
- [`deadnix`](https://github.com/astro/deadnix) — Scans for unused `let` bindings, unreferenced function arguments and dead `with` statements.
- [`statix`](https://github.com/nerdypepper/statix) — Analyses expressions for anti-patterns e.g. unused `args`, unnecessary `with` statements and deprecated idioms.

The formatter module at `formatter.nix` is passed through `treefmt-nix`'s `evalModule`, which outputs a combined wrapper binary. The wrapper runs all three tools in sequence.

## Deployment

> [!NOTE]
> These instructions document the bootstrapping process for deploying to a new machine. It is **not** intended as a guide for others to install this configuration. Once again, this configuration is shared for reference and inspiration, **NOT** adoption.

> [!CAUTION]
> The configuration expects the flake to live in `$HOME/.nixos`.
>
> Your username and hostname per host are the `mkHost` calls at the bottom of `flake.nix`; shared values are built in `modules/globals.nix`.
>
>**Forgetting to update these values will result in a broken configuration.**

1. **Clone**

```bash
   nix-shell -p git
   git clone https://github.com/goon/nixos ~/.nixos
   cd ~/.nixos
```

2. **Run the Bootstrap Script**

```bash
   ./bootstrap.sh
```

## Credits

Huge thank you to the countless configurations made public that I ~~copied~~, referenced, learnt from and that inspired me to take my config to the deepest pits of hell.

Both [hlissner](https://github.com/hlissner/dotfiles) and [fufexan](https://github.com/fufexan/dotfiles)'s configurations heavily informed and inspired my own, and many more:

namishh — seniormatt — anotherhadi — vic — vimjoyer — mitchellh — gvolpe — librephoenix 

Due to my dementia I may have missed many. Regardless, I am thankful. 

## License 

This repository is licensed under the **[MIT LICENSE](/LICENSE)**. 

<p align="center"><img src="https://raw.githubusercontent.com/catppuccin/catppuccin/main/assets/footers/gray0_ctp_on_line.svg?sanitize=true" /></p>
