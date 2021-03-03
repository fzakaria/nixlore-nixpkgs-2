From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lxd: fixup of 4adcb006
Date: Wed, 03 Mar 2021 00:20:55 +0000
Message-ID: <114925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114925
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix broken evaluation due to stupid typo.

###### Things done

- [x] Tested `virtualisation.lxd.enable = true;`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @Lillecarl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114925
base-commit: ea22dee42bf32fe69ba92a2ba79c33c9e456983a
