From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager: Missing toolbar icons
Date: Mon, 12 Jul 2021 17:53:52 +0000
Message-ID: <130034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130034
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The toolbar buttons for running, stopping, etc. VMs don't have their normal icons, just some default replacements.

**To Reproduce**
Steps to reproduce the behavior:
1. Start virt-manager.
2. Look at its toolbar.

**Expected behavior**
All the virt-manager toolbar buttons have their usual icons.

**Screenshots**
[toolbar screenshot](http://www.zamazal.org/wp-content/uploads/sites/3/2021/07/virt-manager-screenshot.jpg)

**Notify maintainers**
@qknight @offline @fpletz @globin

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1408.9376bf7b342 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1408.9376bf7b342, nixos-unstable-21.11pre301414.45fc7d4a35c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130034
