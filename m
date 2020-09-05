From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atom can not delete files
Date: Sat, 05 Sep 2020 14:32:25 +0000
Message-ID: <97233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97233
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It is not possible to delete files in atom.

**To Reproduce**
Steps to reproduce the behavior:
1. Open `atom`
2. Try to delete a file

**Expected behavior**
This action should not result in an error.

**Notify maintainers**
@offlinehacker @nequissimus @ysndr

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.61, NixOS, 20.03.2862.925ae0dee63 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(root): `"home-manager-20.03, nixos-20.03.2862.925ae0dee63, nur-gerschtli, unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- atom
- atom-beta
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97233
