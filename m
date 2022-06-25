From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] move passwdEntry type
Date: Sat, 25 Jun 2022 12:35:21 +0000
Message-ID: <179002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179002
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- lib.types, nixos/users: Make passwdEntry available
- nixos/systemd-stage-1: use types.passwdEntry in emergencyAccess

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179002
base-commit: 41c91c48eee8801b91eb6c18ef763b11dc059047
