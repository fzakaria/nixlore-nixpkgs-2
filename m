From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rclone: add filesystem helpers
Date: Sun, 01 Oct 2023 22:33:07 +0000
Message-ID: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a symlink to rclone: mount.rclone

fixes #258478

EDIT:
also adds rclonefs, needed for non-root mounting

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258487
base-commit: 142074c2a84ea2f018ed729e9ff6ee97c4f022b8
