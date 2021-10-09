From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.pylint: 2.10.2 -> 2.11.1
Date: Sat, 09 Oct 2021 13:52:38 +0000
Message-ID: <141107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141107
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python3Packages.pylint: 2.10.2 -> 2.11.1
  - python3Packages.astroid: 2.7.3 -> 2.8.2
  - python3Packages.python-lsp-server: unlock pylint

`pylint` upgrade came up as a dependency of fixing `spyder` for Python38. As this seems a change with large effects. I'll try to avoid this. [Back to drawing board.]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141107
base-commit: f358794824b4595d77fec93732485d329ed7b0e0
