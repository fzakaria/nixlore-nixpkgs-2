From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.cairo2: refactor
Date: Thu, 10 Jun 2021 01:15:11 +0000
Message-ID: <126431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126431
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Checksum has been changed! Used `nix-prefetch-url`.
  * I don't understand why it is different with `nix-prefetch-url`.
* Removes: minimalOCamlVersion ["4.02"; (typo)]
* clean-up

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126431
base-commit: 1fe827462c840649f77cf1e2d722c60a640d7787
