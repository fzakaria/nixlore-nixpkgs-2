From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: use `intersectAttrs` instead of `intersectLists`
Date: Sat, 17 Dec 2022 12:06:57 +0000
Message-ID: <206525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206525
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better complexity.

Will need to be retargeted to `staging-next` if the branch-off happens before this is merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206525
base-commit: 392cc9b8fef346c0d5fe9e6627bca4864ac50874
