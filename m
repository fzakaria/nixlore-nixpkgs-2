From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mit-scheme: 10.1.10 -> 11.2
Date: Sat, 07 Aug 2021 04:12:56 +0000
Message-ID: <132965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132965
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ncurses as a propagated build input.
Add ghostscript, autoconf, and libtool as native build inputs.
Add epsf and texinfo to the texLive closure.
Support aarch64 Linux, and remove support for i686 Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132965
base-commit: d6732c5f6a90f8edfbc5304053c2e31cf73589f4
