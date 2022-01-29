From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: add mkPackageOption to default.nix
Date: Sat, 29 Jan 2022 17:30:25 +0000
Message-ID: <157301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157301
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was forgotten in #155669. tested by running `lib.mkPackageOption pkgs "hello" {}` in repl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157301
base-commit: a64f60b1b86551ea0be22652dd931be7adeb6ef5
