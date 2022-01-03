From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "libcaca: 0.99.beta19 -> 0.99.beta20"
Date: Mon, 03 Jan 2022 12:33:11 +0000
Message-ID: <153321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153321
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#153140

This broke libvlc and by extension KDE and therefore nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153321
base-commit: c9121627e17de8646593ce00f90c84600e32d3d1
