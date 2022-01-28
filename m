From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/nix-daemon: use structural settings"
Date: Fri, 28 Jan 2022 00:20:53 +0000
Message-ID: <157077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157077
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#139075

Some regressions were introduced by the PR which needs to be more thoroughly reviewed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157077
base-commit: dff905b0847b11280c07dec9fb6959a9596d8d14
