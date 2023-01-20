From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `waydroid first-launch` fails to launch
Date: Fri, 20 Jan 2023 08:50:59 +0000
Message-ID: <211741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211741
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`waydroid first-launch` fails with `ERROR: Namespace Gtk not available`

### Steps To Reproduce
```
sudo waydroid init
sudo waydroid first-launch
```
### Expected behavior
A GUI pops open

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This in a sway session

### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2, NixOS, 22.11 (Raccoon), 22.11.20230106.2dea899`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211741
