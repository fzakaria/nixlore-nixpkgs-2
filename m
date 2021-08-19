From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python38Packages.pytest-mpl: 0.12 -> 0.13" - mistaken merge
Date: Thu, 19 Aug 2021 23:03:09 +0000
Message-ID: <134901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134901
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#134812

Approved/merged wrong PR. This actually seems to break `datashader`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134901
base-commit: 28911cf33f5e55bd4949354ae1f966477232e8d6
