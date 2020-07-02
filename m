From: "johannesloetzsch" <johannesloetzsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blockdiag: fix missing dependency
Date: Thu, 02 Jul 2020 23:53:25 +0000
Message-ID: <92108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92108
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it yields „ModuleNotFoundError: No module named 'pkg_resources'“

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92108
base-commit: b8a5884ed089534dd0af4ec1765c0474a0c42f58
