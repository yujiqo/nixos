# AGENTS.md

Instructions for AI coding agents working on this repo. The [README](README.md) is the human version, and the conventions there apply here too.

## What this is

One flake that builds three machines for one user: `thinkpad` and `tuf` (NixOS, `x86_64-linux`) and `macbook` (nix-darwin, `aarch64-darwin`). Home-manager runs as a NixOS/nix-darwin module, so a system switch applies the home config too. The desktop and terminal setup come from the [yurice](https://github.com/yujiqo/yurice) flake input. Personal plain-text configs come from [dotfiles](https://github.com/yujiqo/dotfiles).

## Layout

- `flake.nix`: inputs, the user name (`specialArgs.user`), the host list and the formatter (alejandra).
- `hosts/<name>/`: `default.nix` with only what's unique to that machine, plus `hardware-configuration.nix` on NixOS hosts.
- `modules/shared/`: system modules for both OSes (nix settings and gc, the `pkgs.unstable` overlay, home-manager wiring, ssh and tailscale).
- `modules/nixos/` and `modules/darwin/`: system modules for each OS. `modules/nixos/desktop/` and `modules/nixos/server/` are roles, and each NixOS host imports one of them next to `modules/nixos`. `thinkpad` is a desktop, `tuf` is a headless server.
- `modules/home-manager/`: `default.nix` is the home root for every host (stateVersion, yurice, the `dotfile` helper). `common/` is every host, `linux/` is linux desktops (attached by `modules/nixos/desktop/`), `darwin/` is the mac.
- `yurice/` and `dotfiles/`: separate git repos, gitignored here. See below.

## Separate repos inside this one

`yurice/` and `dotfiles/` have their own git history and their own rules. `yurice/AGENTS.md` applies to anything under `yurice/`. Don't edit either of them as part of a change to this repo unless the task is about them, and say so when you do.

Program configs live in those repos in their own formats, even when home-manager has options for them. Nix here only installs packages and creates symlinks. `programs.yurice.configDir` and the `dotfile` helper link through `mkOutOfStoreSymlink`, so edits in `yurice/config/` and `dotfiles/config/` apply live without a rebuild. A new dotfile is linked with `dotfile "<path>"` (`dotfile "git"` points at `dotfiles/config/git`) in the module that owns that program.

The `yurice` input is pinned in `flake.lock` to a pushed commit. To try local yurice changes, build with `--override-input yurice git+file://$HOME/.nixos/yurice`.

## Rules

- Every `default.nix` in `modules/` is a module whose `imports` list pulls in its folder, sorted alphabetically. A new file gets added to that list.
- A host dir holds only what's unique to that machine. If two hosts share a setting, it goes in `modules/`.
- Platform code lives in its platform dir, not behind `mkIf` or `isDarwin` checks. System settings both OSes share go in `modules/shared/`.
- The user name comes from the `user` special arg. Never hardcode `yujiqo` or `/home/yujiqo` in modules. In home-manager use `config.home.homeDirectory`.
- Stable `nixos-26.11` is the default. Anything newer is pulled explicitly with `pkgs.unstable.<name>`. Don't add a new nixpkgs input for that.
- New inputs follow `nixpkgs` (`inputs.nixpkgs.follows = "nixpkgs"`) when they take one. Inputs that are only files use `flake = false`.
- Each home-manager folder installs packages from one `packages.nix`, grouped under `# --- category ---` comments. Every entry gets a short trailing `# why it's here`. `config.nix` holds how those programs are configured. Self-contained features (pwa, desktop, automount) get their own file.
- Prefer a NixOS or home-manager option over `home.packages` when one exists and it does more than install the package (a service, a udev rule, a wrapper).
- On the mac, GUI apps are Homebrew casks in `modules/darwin/homebrew.nix`, not nixpkgs.
- Don't edit `hardware-configuration.nix` by hand. It's generated with `nixos-generate-config --show-hardware-config`. Machine overrides go in the host's `default.nix`.
- Never change `stateVersion` or `system.stateVersion`.
- Comments are short, lowercase and explain why, not what: hardware facts (`# intel iris xe`), non-obvious values, platform quirks. Don't comment code that reads clearly on its own. Don't leave commented-out code.
- No secrets in the repo. It's public.
- Keep it simple. Don't add options, abstractions or helper functions for one caller. Small attrsets inline beat a `let` with one binding.

## Checks

Flakes only see files git knows about. A new untracked file is invisible to `nix build` and `nix eval` until it's tracked. Don't stage it yourself. Either ask the user to `git add -N` it, or copy the tree (`git ls-files -co --exclude-standard`) into a temp dir and build that with a `path:` flake ref.

Run these before calling a change done:

```sh
nix fmt .                                                                    # alejandra, if Nix files changed
nix flake check --no-build                                                   # evaluates every output
nixos-rebuild build --flake .#thinkpad                                       # and .#tuf, if a NixOS module or host changed
nix eval .#darwinConfigurations.macbook.config.system.build.toplevel.drvPath # if darwin or shared changed
```

Don't run `nixos-rebuild switch`, `darwin-rebuild switch`, `nix flake update` or anything with `sudo` unless the user asks. Building is enough to verify. Tell the user which switch command to run.

## Docs

The README changes in the same change as the code when it describes what you touched: the host table, the tree, the wiring snippet, the conventions and the list of `pkgs.unstable` packages.

The README is casual and lowercase. Follow these rules for anything you write in it:

- Be direct and concrete: real names, numbers and paths. If a detail is unknown, leave a TODO instead of guessing.
- Plain words. Avoid "leverage", "delve", "seamless", "robust" and similar.
- Paragraphs by default. Use bullets only for real lists.
- No bold or italics except where truly needed, and em dashes only rarely.
- No intro fluff and no recap endings.

## Git

- The user makes every commit. Don't commit, push, stage, tag or open pull requests unless they ask for it.
- For multi-step work, do one step, verify it, then stop and say what changed, what to expect after a switch and what to check before committing.
- Commit messages, when asked for one, are `type: short lowercase imperative`, where type is `feat`, `fix`, `docs` or `chore`, like `chore: add vpl-gpu-rt for tuf host` or `chore: update yurice flake`. Name the host or module when it isn't obvious.
