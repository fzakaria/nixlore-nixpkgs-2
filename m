From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lua*Packages.cqueues: fixup darwin build"
Date: Sun, 07 Jun 2020 08:26:31 +0000
Message-ID: <89728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89728
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 47ad7d313135f97815efa2eaacfd7fdb52cc689c.
The fix isn't needed after the update contained in PR #89632.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89728
base-commit: 355eed433ba13deef4989dc0c2d8ace5cb76feae
