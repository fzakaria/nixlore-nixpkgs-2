From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[staging-next] kubo: use buildGo120Module due to breakage after default go version bump"
Date: Fri, 13 Oct 2023 22:40:37 +0000
Message-ID: <260957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260957
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#257901

As per comment https://github.com/NixOS/nixpkgs/pull/257901#issuecomment-1751995132 by maintainer @Luflosi.

Targetting https://github.com/NixOS/nixpkgs/pull/257792/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260957
base-commit: 2c4a6562d10fa455fa1c15cf91d06e4bc6efb7cd
