From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lib.customisation: uncurry makeScopeWithSplicing"
Date: Fri, 28 Jul 2023 21:04:48 +0000
Message-ID: <245955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245955
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#245824, because it's a breaking change to `lib` without appropriate deprecation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245955
base-commit: 49b4b4e8725fa0791d3a3c40bd7ea15b5ce7ff8f
