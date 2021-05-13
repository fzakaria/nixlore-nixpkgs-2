From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xorg.xorgproto: 2021.3 -> 2021.4 & xorg.libXfixes: 5.0.3 -> 6.0.0
Date: Thu, 13 May 2021 03:10:54 +0000
Message-ID: <122792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122792
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://lists.x.org/archives/xorg-announce/2021-April/003085.html
https://lists.x.org/archives/xorg-announce/2021-May/003086.html

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122792
base-commit: 5b278213a2bcf07c3dc2f71305100bba9010e8f5
