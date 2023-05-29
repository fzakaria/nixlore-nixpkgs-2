From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cypthon: moduralize so it can be called with other versions
Date: Mon, 29 May 2023 12:45:34 +0000
Message-ID: <234797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234797
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows passing in `hash` and `url` of any Python to build it, while not changing the output hashes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234797
base-commit: b00749a5b5ef1e4125a356b28a011e30498d7164
