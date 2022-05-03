From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarn2nix: extend NixOS/nix#5128 workaround to 2.4+
Date: Tue, 03 May 2022 10:01:58 +0000
Message-ID: <171379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171379
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/141005 continued.

The issue was not fixed in later versions, so we need the workaround for all versions [greater than `2.4pre`](https://github.com/NixOS/nix/issues/4713#issuecomment-821031575).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171379
base-commit: d33eace057c830a5c1b43914d1e4287f7db605bb
