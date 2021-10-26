From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Haskell: haskell.lib.composable init and switch
Date: Tue, 26 Oct 2021 10:28:41 +0000
Message-ID: <142940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142940
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes https://github.com/NixOS/nixpkgs/pull/100732

Basically, makes the `drv` argument to everything in `haskell.lib` the last argument. Some discussion in the above PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142940
base-commit: 8b7c314eae6c608084d3ba5365617405f66167a6
