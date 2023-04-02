From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lua: split manual into separate output
Date: Sun, 02 Apr 2023 00:33:36 +0000
Message-ID: <224295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224295
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, make sure that "doc" outputs of different versions of lua are
co-installable, so user can install multiple manuals and read them
side-by-side.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224295
base-commit: 84208ebfd77c582c8b2580f9dbe0dcefa5f22c5d
