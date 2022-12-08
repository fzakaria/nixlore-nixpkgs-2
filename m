From: "SeungheonOh" <SeungheonOh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `prusa-slicer` fails to build
Date: Thu, 08 Dec 2022 22:57:26 +0000
Message-ID: <205215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205215
X-GitHub-Login: SeungheonOh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
`nix run nixpkgs#prusa-slicer` on `nixpkgs-unstable`

It builds in `nix-shell`. I'm not sure why.

### Build log
https://gist.github.com/SeungheonOh/e1087bdd3551ceaa57495786c07e7f83

### Notify maintainers
@Moredread

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 23.05 (Stoat), 23.05.20221208.52665b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205215
