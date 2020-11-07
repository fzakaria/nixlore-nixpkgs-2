From: "flozy" <flozy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] krusader: added qtbase in mkDerivation
Date: Sat, 07 Nov 2020 17:58:24 +0000
Message-ID: <103094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103094
X-GitHub-Login: flozy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation for this change: https://github.com/NixOS/nixpkgs/issues/103033
Error description is here: https://nixos.wiki/wiki/Qt   Paragraph: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
https://github.com/NixOS/nixpkgs/issues/65399

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103094
base-commit: 799f0cf9a356a1579988aa47de9138c49fbf2db2
