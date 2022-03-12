From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "fish: 3.3.1 -> 3.4.0"
Date: Sat, 12 Mar 2022 21:22:56 +0000
Message-ID: <163904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163904
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#163886

Failed to build on aarch64-linux, as caught by ofborg: https://github.com/NixOS/nixpkgs/pull/163886#issuecomment-1065962175.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163904
base-commit: d31e17cfeb1b08fe9de79339634c6c715343dfd3
