From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/syncthing: match stale ids by subtracting in jq"
Date: Tue, 10 Oct 2023 22:48:07 +0000
Message-ID: <260303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260303
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#259259 We need to write tests for that issue... Closes #260262 . Reopens https://github.com/NixOS/nixpkgs/issues/259256 .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260303
base-commit: 6844fde418c9d745b47d5011263a2d5a1108e1a8
