From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] taler-exchange: 0.8.1 -> 0.8.5 and taler-merchant: 0.8.0 -> 0.8.3
Date: Mon, 04 Oct 2021 12:48:26 +0000
Message-ID: <140477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested via post install checks. For taler-exchange there is at least [an integration test of a reverse dependency](https://github.com/ngi-nix/anastasis)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of **some** binary files (usually in `./result/bin/`)
- 21.11 Release Notes: -> not a breaking change
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] sandbox enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140477
base-commit: 5328cb950409ebb0ae5d2809bcad58443a47c287
