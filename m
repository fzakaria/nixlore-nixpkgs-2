From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Module-builtin assertions, disabling assertions and submodule assertions"
Date: Fri, 18 Dec 2020 15:43:25 +0000
Message-ID: <107159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107159
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#97023 due to infinite recursion problems: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-748155199

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107159
base-commit: fd1cc29974de2255d407a706f23aacdfb76f543b
