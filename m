From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [22.05] cinnamon.cinnamon-common: many fixes
Date: Sun, 16 Oct 2022 15:03:26 +0000
Message-ID: <196285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196285
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Actually I should do this earlier, but I hope this is better than no backport.

Partly backports https://github.com/NixOS/nixpkgs/pull/186742, https://github.com/NixOS/nixpkgs/pull/187434, https://github.com/NixOS/nixpkgs/pull/190918, https://github.com/NixOS/nixpkgs/pull/194687, https://github.com/NixOS/nixpkgs/pull/187856.

Fixes or helps https://github.com/NixOS/nixpkgs/issues/168924, https://github.com/NixOS/nixpkgs/issues/101881, https://github.com/NixOS/nixpkgs/issues/129946, https://github.com/NixOS/nixpkgs/issues/177041, https://github.com/NixOS/nixpkgs/issues/194612 (on 22.05).

###### Things done

- [x] Boot into a Cinnamon 5.2 VM and check if all fixes still applies
- [x] Re-visit all related upstream code

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196285
base-commit: 8de8b98839d1f20089582cfe1a81207258fcc1f1
