From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS removed?
Date: Sun, 18 Jul 2021 23:05:57 +0000
Message-ID: <130584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130584
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHCJS was removed in cb4346597f033750a432f0161eb5d2c426776960 along with GHC 8.6. If this is a conscious decision, I question why then `pkgs/development/compilers/ghcjs-ng` is still in the tree. Besides, the commit message says nothing of GHCJS. If this was an accident, probably a good idea to revert that. In any case, I'll be grateful for some explanation.

/cc @peti

Sorry I didn't follow the "proper" issue template, but there are no "question" templates and I don't know how to contact all concerned parties otherwise.

Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130584
