From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: Half-Life: Seg-fault
Date: Wed, 01 Sep 2021 06:21:33 +0000
Message-ID: <136352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136352
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug!

Probably need a extraLibraries32/extraPkgs32 option to specify 32bit packages. Or I need to report this upstream.

[image](https://user-images.githubusercontent.com/364160/131621064-034db8c2-b172-4860-a8c4-f7097db33ec3.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... Install Half-Life
2. ... Use steam-runtime
3. ... launch game.
### Notify maintainers

@jagajaga @jonringer
### Metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.13.12, NixOS, 21.05.2734.74d017edb67 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(daniel): `""`
 - channels(root): `"nixos-21.05.2734.74d017edb67, nixos-unstable-21.11pre312335.8d8a28b47b7, nixpkgs-master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136352
