From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ophis: does not build
Date: Sat, 01 May 2021 17:57:36 +0000
Message-ID: <121414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121414
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On current nixos-unstable (8e4fe32876ca15e3d5eb3ecd3ca0b224417f5f17), `ophis` fails to build

**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell -p ophis

```
unpacking sources
unpacking source archive /nix/store/a67x8xbmx5mn5x0wsp7b47jpi64ml7m4-source
source root is ./src
chmod: cannot access './src': No such file or directory
```

**Notify maintainers**

@AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121414
