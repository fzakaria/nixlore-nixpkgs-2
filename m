From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Python Updates 2022-06-01 (was: python3: 3.9 -> 3.10)
Date: Wed, 01 Jun 2022 19:09:27 +0000
Message-ID: <175805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175805
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First staging run after the 22.05 release. During this cycle we update `python3` from 3.9 to 3.10, while still recursing into both versions.

Reopened on python-updates so we have a jobset where we can build the resulting changes.

https://hydra.nixos.org/jobset/nixpkgs/python-updates

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175805
base-commit: 8fae407ba476cce1f83adbe21eae781216d5e228
