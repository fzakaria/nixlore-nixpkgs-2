From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.rtl8821ce: patch for 5.19.2 compatibility
Date: Tue, 23 Aug 2022 12:22:04 +0000
Message-ID: <188013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188013
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxPackages.rtl8821ce: patch for 5.19.2 compatibility

* Fixes: `nix build .#linuxPackages_latest.rtl8821ce`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188013
base-commit: b0cbfe7eff65923bb4b40ac1fb5349dd792f8377
