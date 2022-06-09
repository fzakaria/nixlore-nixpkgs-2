From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nodejs-10_x: remove"
Date: Thu, 09 Jun 2022 00:14:09 +0000
Message-ID: <176967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176967
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#175637 because that broke evaluation when aliases are disabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176967
base-commit: 6c2776e8f276850336f19281ceb7bd8bd9c108c0
