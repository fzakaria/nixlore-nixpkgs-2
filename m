From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [23.05] nixVersions: 2.15.0 -> 2.15.1, nixVersions: add 2.16.1, nixVersions.minver: init
Date: Wed, 07 Jun 2023 10:41:58 +0000
Message-ID: <236430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236430
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports:

 - #236268
 - ~~#233439~~ (Edit: Removed, as this would change `nixVersions.stable`, sorry!)
 - #234070
 - #235221 (Edit: 95b82210876197d231f81c6be34320c56c04be31, which was part of this PR was dropped, since it would change `nixVersions.unstable`.)
 - #235012

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236430
base-commit: 524ffaae09275bc6075ec8a983bf87b0e1da9a45
