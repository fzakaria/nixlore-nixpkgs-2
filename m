From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] graylog: 3.3.9 -> 4.0.5
Date: Sat, 27 Mar 2021 16:57:44 +0000
Message-ID: <117808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117808
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New upstream version

###### Things done

- [x] Tested with `nixos/tests/graylog.nix`
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Ensured that relevant documentation is up to date — should we link to the [upstream upgrade notes](https://docs.graylog.org/en/4.0/pages/upgrade/graylog-4.0.html#upgrade-from-33-to-40) in the nixos release notes here?
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117808
base-commit: f615c23325e13a54ba18cdfabd1eaf7ace0b0741
