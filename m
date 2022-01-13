From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sqlcipher: enable JSON1 extension
Date: Thu, 13 Jan 2022 09:30:51 +0000
Message-ID: <154863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154863
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

our sqlite has JSON1 enabled but sqlcipher doesn't. It is used in sqlitebrowser now so it should maintain parity.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154863
base-commit: 665a4df77bf59dce04a00bdd4620aba43d4910bd
