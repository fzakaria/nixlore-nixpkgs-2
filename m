From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "qt5.qtbase: fix cross"
Date: Sat, 26 Aug 2023 23:09:49 +0000
Message-ID: <251681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251681
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#227900

This change should have gone through `staging`, as it is definitely a mass rebuild.

cc @amjoseph-nixpkgs @vcunat @RaitoBezarius @dotlambda.

Feel free to re-open targeting the appropriate branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251681
base-commit: 39ab45da6e5ff225d3963f8714b343e0796ae203
