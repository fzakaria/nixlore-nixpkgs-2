From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "pahole: 1.23 -> 1.24"
Date: Thu, 27 Oct 2022 08:26:50 +0000
Message-ID: <198026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198026
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#194551

It broke build of some kernel branches, so let's revert for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/198026
base-commit: 6a5e5c486c694794a094f6441bcfa1ca4adb169e
