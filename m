From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixosTests.keymap.qwertz: reduce platforms in `tested`"
Date: Sat, 04 Dec 2021 03:10:07 +0000
Message-ID: <148546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148546
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#147715

with https://github.com/NixOS/nixpkgs/pull/148491

we should no longer need to disable the qwertz tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148546
base-commit: e34c5379866833f41e2a36f309912fa675d687c7
