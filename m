From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-21.11] nncp: 7.7.0 -> 8.0.2
Date: Tue, 21 Dec 2021 15:48:21 +0000
Message-ID: <151591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151591
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update introduces an encrypted packet format that is
incompatible with releases older than 8.0.0.

Backport of commit 2d4524eb8cfc0d554d281fd932ff264d2c114f9e

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151591
base-commit: 9ab7d12287ced0e1b4c03b61c781901f178d9d77
