<div align="center">

<img src="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nix-snowflake-colours.svg" width="120" alt="nixos logo">

# nixos

_after some thinking... i have decided to stop thinking._

[![NixOS 26.11](https://img.shields.io/badge/NixOS-26.11-5277C3?style=for-the-badge&logo=nixos&logoColor=white)](https://nixos.org)
[![nixpkgs unstable](https://img.shields.io/badge/nixpkgs-unstable-7EBAE4?style=for-the-badge&logo=nixos&logoColor=white)](https://github.com/NixOS/nixpkgs/tree/nixos-unstable)
[![home-manager](https://img.shields.io/badge/home--manager-26.11-5277C3?style=for-the-badge&logo=nixos&logoColor=white)](https://github.com/nix-community/home-manager)
[![nix-darwin](https://img.shields.io/badge/nix--darwin-26.11-7EBAE4?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/nix-darwin/nix-darwin)

![flakes](https://img.shields.io/badge/flakes-enabled-1e1e2e?style=flat-square&logoColor=7EBAE4)
![formatter](https://img.shields.io/badge/fmt-alejandra-1e1e2e?style=flat-square)
![platforms](https://img.shields.io/badge/platforms-x86__64--linux%20·%20aarch64--darwin-1e1e2e?style=flat-square)
[![license](https://img.shields.io/badge/license-MIT-1e1e2e?style=flat-square)](LICENSE)

</div>

my nixos + nix-darwin config as one flake. three machines, two operating systems,
one user (`yujiqo`). stable `nixos-26.11` everywhere, `nixpkgs-unstable` only where i need it.

---

## Hosts

| Host       | OS         | Arch             | Hardware                                                                               | Dir                                 |
| ---------- | ---------- | ---------------- | -------------------------------------------------------------------------------------- | ----------------------------------- |
| `thinkpad` | NixOS      | `x86_64-linux`   | Intel iGPU (`intel-media-driver`, `vpl-gpu-rt`), battery charge limit `85,90`          | [`hosts/thinkpad/`](hosts/thinkpad) |
| `tuf`      | NixOS      | `x86_64-linux`   | headless, NVIDIA for compute (open driver, docker), battery charge limit `60`          | [`hosts/tuf/`](hosts/tuf)           |
| `macbook`  | nix-darwin | `aarch64-darwin` | Apple Silicon. GUI apps are Homebrew casks, theme comes from the wallpaper via matugen | [`hosts/macbook/`](hosts/macbook)   |

shared across hosts

- desktop (`thinkpad`): niri + quickshell, greetd, adw-gtk3, gnome/gtk portals. all from the yurice flake modules
- shell: fish + starship, kitty, tmux, neovim. also from yurice (`tuf` and the mac get this part only)
- network: tailscale, amnezia-vpn client (`thinkpad`), ssh with keys only, nftables firewall
- nix: flakes, weekly gc of anything older than 7 days
- ai agents: claude-code, codex, opencode, with their configs and skills (`common/config.nix`)
- locale: `en_US.UTF-8`, `us,ru` layout with caps ↔ escape and right ctrl to switch.
  time zone is managed by yurice on `thinkpad`, `Asia/Almaty` on `tuf` and the mac

---

## Layout

### tree

```text
.
├── flake.nix                     # inputs (incl. yurice), the user name, hosts, formatter
├── hosts/
│   ├── thinkpad/                 # default.nix (only what's unique to it) + hardware-configuration.nix
│   ├── tuf/                      # same shape as thinkpad, plus the gpu and the battery limit
│   └── macbook/                  # default.nix (hostname + platform)
├── modules/
│   ├── shared/                   # nixos + darwin: nix settings + gc, `pkgs.unstable` overlay, home-manager wiring, ssh + tailscale
│   ├── nixos/                    # system modules for every NixOS host (intel igpu, network, docker, ...)
│   │   ├── desktop/              # yurice, greeter, bluetooth, tablet, libvirt. also attaches home-manager/linux
│   │   └── server/               # always-on settings, minecraft
│   ├── darwin/                   # system modules for the mac
│   └── home-manager/
│       ├── default.nix           # home root for every host: stateVersion, yurice, `dotfile` helper
│       ├── common/               # every host
│       ├── linux/                # linux desktops
│       └── darwin/               # the mac
├── yurice/                       # separate repo: the rice!!! (live checkout of the flake input)
└── dotfiles/                     # separate repo: personal plain-text configs!!!
```

> [!NOTE]
> **`yurice/` and `dotfiles/` are separate git repos.** they're gitignored here and cloned inside this one.
>
> - [**yurice**](https://github.com/yujiqo/yurice): the rice. also a flake input (`github:yujiqo/yurice`)
>   that exports `nixosModules.default` and `homeModules.default`.
> - [**dotfiles**](https://github.com/yujiqo/dotfiles): configs with personal settings.
>
> the yurice home module installs the packages and links the configs. `programs.yurice.configDir` points it at
> the local checkout, so the links go through `mkOutOfStoreSymlink` and you can edit the rice live without a rebuild.
> dotfiles are linked the same way with the `dotfile` helper (`dotfile "git"` → `dotfiles/config/git`), each one
> in the module that owns the program. with a live `configDir`, yurice also links `~/.config/yurice/custom` → `yurice/config/custom/`
> (gitignored in yurice, for personal overrides).

### how the rice is wired

```nix
# modules/nixos/desktop/yurice.nix
programs.yurice = {
  enable = true;                    # niri, portals, fonts, pipewire, bluetooth, networkmanager, ...
  greeter.enable = true;            # quickshell greeter on greetd
  greeter.quickshellPackage = pkgs.unstable.quickshell;
  greeter.niriExtraConfig = ''...'';     # output scaling for the greeter (eDP-1)
};

# modules/home-manager/default.nix (every host)
programs.yurice = {
  terminal.enable = true;
  configDir = "${repo}/yurice/config";
};
# modules/home-manager/linux/desktop.nix
programs.yurice.desktop.enable = true;
# modules/home-manager/darwin/config.nix
programs.yurice.wallpaperSync.enable = true; # matugen palette follows the mac wallpaper
```

home-manager runs as a nixos/nix-darwin module, so the system switch applies the home config too.
there is no separate `home-manager switch`.

the system-level services (pipewire, upower, bluetooth, ...) are `mkDefault`, so a host can override them.
neovim language servers are not part of the rice, they're in `modules/home-manager/common/packages.nix`.

<details>
<summary><b>useful abbrs for the custom fish config</b></summary>

the rice's `config.fish` sources `~/.config/yurice/custom/fish/config.fish` if it exists. it's linked from
`dotfiles/config/yurice/fish/config.fish`:

```fish
if status is-interactive
  abbr -a nixos-switch "sudo nixos-rebuild switch --flake"
  abbr -a darwin-switch "sudo darwin-rebuild switch --flake"
end
```

</details>

### the server

`tuf` has no desktop, only the terminal part of yurice. it sits somewhere plugged in and i use it over ssh.

`modules/nixos/server/always-on.nix` ignores the lid, turns sleep off and reboots after a kernel panic. a frozen kernel or a stuck
shutdown gets reset by the hardware watchdog. the battery stops charging at 60%, so it only covers power cuts.

the built-in keyboard and touchpad turn off when linux starts, and the panel a minute later. to use the console, connect a usb keyboard.
the power button and the boot menu still work. `fwupdmgr` wakes the panel until the next reboot, so its timer is off and firmware
updates are manual.

tailscale runs on every host. each machine needs one login, which survives reboots:

```sh
sudo tailscale up   # open the link it prints
ssh tuf             # from any machine in the tailnet
```

disable key expiry for `tuf` in the [admin console](https://login.tailscale.com/admin/machines), or it drops off the tailnet when the key expires.
a new machine also needs its ssh key in `modules/nixos/users.nix`.

minecraft listens on `tuf:25565`. the world and `server.properties` are in `/var/lib/minecraft`:

```sh
journalctl -fu minecraft-server                              # logs
echo "op <name>" | sudo tee /run/minecraft-server.stdin      # server console
sudo systemctl stop minecraft-server                         # free 3gb of ram before training
```

for the gpu, use `uv` (pytorch wheels find cuda through nix-ld) or docker:

```sh
nvidia-smi
docker run --rm --device nvidia.com/gpu=all ubuntu nvidia-smi
```

### drawing tablet

the kamvas needs three things that only work together:

- `modules/nixos/desktop/hardware.nix` patches opentabletdriver, so its virtual tablet is always 1920x1080 and doesn't depend on the monitors
- `dotfiles/config/yurice/niri/config.kdl` maps the pen to the kamvas by monitor name. niri also rotates it with the screen
- `dotfiles/config/OpenTabletDriver/settings.json` has the buttons, and the display area `1920x1080` at `960, 540` with rotation `0`. don't change the area or the rotation in the app

---

## Usage

### bootstrap

the symlinks expect everything under `~/.nixos`:

```sh
git clone git@github.com:yujiqo/nixos.git    ~/.nixos
git clone git@github.com:yujiqo/yurice.git   ~/.nixos/yurice
git clone git@github.com:yujiqo/dotfiles.git ~/.nixos/dotfiles
cd ~/.nixos
```

if `~/.config/OpenTabletDriver` or `~/.config/btop` already exists as a real folder, move it away before the first switch.
home-manager can't replace a folder with a link.

### rebuild

```sh
sudo nixos-rebuild switch --flake .#thinkpad   # thinkpad
sudo nixos-rebuild switch --flake .#tuf        # tuf
sudo darwin-rebuild switch --flake .#macbook   # macbook
```

### maintain

```sh
nix flake update          # bump every input, yurice included
nix flake update yurice   # pick up pushed yurice changes only
nix fmt .                 # format every .nix file with alejandra
nix flake show            # list what the flake exports
```

### working on the rice

config edits in `yurice/config/` apply live. changes to yurice's nix modules (packages, services, greeter)
need a rebuild. to try them before pushing, build against the local checkout:

```sh
sudo nixos-rebuild switch --flake .#thinkpad --override-input yurice git+file://$HOME/.nixos/yurice
```

`git+file` only sees files git knows about, so `git add` (or `git add -N`) new files first.
once it works, push yurice and run `nix flake update yurice` so the lock points at the new commit.

> [!TIP]
> on the mac, `yurice-sync` rebuilds the matugen palette from the current wallpaper
> (`--force` skips the cache). a launchd agent already runs it whenever the wallpaper
> changes. logs go to `~/Library/Logs/yurice-matugen.log`.

<details>
<summary><b>adding a new nixos host</b></summary>

1. copy an existing host: `cp -r hosts/thinkpad hosts/<name>`
2. regenerate the hardware config on the machine:
   `nixos-generate-config --show-hardware-config > hosts/<name>/hardware-configuration.nix`
3. in `hosts/<name>/default.nix` set `networking.hostName` and keep only what's unique to that machine
   (gpu, displays, host-only packages). everything shared already comes from `modules/nixos`,
   and `modules/nixos/desktop` or `modules/nixos/server` adds the role.
   it assumes an intel igpu and a built-in panel on `eDP-1`, so override those in the host if yours differ
4. add `"<name>"` to the host list in `flake.nix`:

   ```nix
   nixosConfigurations = nixpkgs.lib.genAttrs ["thinkpad" "tuf" "<name>"] (host: ...);
   ```

5. `git add hosts/<name>` (flakes only see tracked files), then `sudo nixos-rebuild switch --flake .#<name>`

</details>

---

## Conventions

- every `default.nix` in `modules/` is a module whose `imports` list (sorted alphabetically) pulls in its folder.
  hosts import `../../modules/nixos` (plus `desktop` or `server` from it) or `../../modules/darwin`, and those attach home-manager with
  `modules/home-manager` + the matching platform folder.
- a host dir holds only what's unique to that machine. if two hosts share a setting, it goes in `modules/`.
- platform code lives in its platform dir, not behind `mkIf`. if something only exists on one OS, it goes in that OS's folder.
  anything both OSes share at the system level goes in `modules/shared/`.
- the user name is set once (`specialArgs.user` in `flake.nix`), never hardcoded in modules.
- program configs stay in their own formats in yurice/dotfiles, even when home-manager has options for them. nix only installs packages and creates symlinks (`dotfile "<path>"`).
- stable is the default. anything newer is pulled explicitly with `pkgs.unstable.*` (claude-code, codex, opencode, quickshell, firefoxpwa, ytmdesktop, tetro-tui, llama-cpp).
- every home-manager folder (`common`, `linux`, `darwin`) installs packages from one `packages.nix`, grouped by `# --- category ---` comments.
  `config.nix` holds how those programs are configured. self-contained features (theme, pwa, desktop, automount) keep their own file.
- each entry in a package list gets a short trailing `# why it's here`.
- `hardware-configuration.nix` is machine-generated, so don't edit it by hand.
- format before committing. `nix fmt .` (alejandra).

## Credits

- [nix-starter-configs](https://github.com/Misterio77/nix-starter-configs) - which is the ultimate template for any nixos configuration imo. this helped me so much after i've rewriten my entire configuration several times.
- [nixmap](https://vimjoyer.com/nixmap/) - by vimjoyer the ultimate nix learning tool, that i found recently.
- all people who make guides on youtube - thank you everyone.

---

<div align="center">
<sub>
  <a href="https://github.com/yujiqo/yurice">yurice</a> ·
  <a href="https://github.com/yujiqo/dotfiles">dotfiles</a> ·
  <a href="LICENSE">MIT</a>
</sub>
</div>
