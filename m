From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] sbclPackages: mark some failing packages as broken
Date: Sun, 13 Nov 2022 23:49:03 +0000
Message-ID: <201101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201101
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #201094 

Added a list of broken packages and re-run `ql-import.lisp`.

Also see https://github.com/NixOS/nixpkgs/pull/200573 https://github.com/NixOS/nixpkgs/pull/195393

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201101
base-commit: 242c648f95f29ff8e2cfa317d61ffc3efc9e6b9e
