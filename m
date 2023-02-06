From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Revert Merge #214786: libvmaf: fix build for BSD"
Date: Mon, 06 Feb 2023 16:47:17 +0000
Message-ID: <214962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214962
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8030c64577a7973d07537e2bb446c14ccedaa14c.

Reverted due to an accidental mass rebuild.  Relanding on staging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214962
base-commit: 73f0983f41716e145a059d01a0020479665ca032
