From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] strings.nix: Fix overly monomorphic type signature comments
Date: Sun, 04 Jul 2021 18:53:10 +0000
Message-ID: <129267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129267
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple comment update:

These functions work on lists of anything, not just lists of strings.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129267
base-commit: 6e83548b0e8885d304c54511263782a9b2a31c15
