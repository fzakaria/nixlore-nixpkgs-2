From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.flit-scm: Fix src hash
Date: Fri, 10 Feb 2023 11:13:17 +0000
Message-ID: <215676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215676
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetcher params were changed in the previous commit (de08f0ba6dec), but the hash wasn't updated.

- Built on platform(s)
  - [x] x86_64-linux

cc @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215676
base-commit: 39d0dc8adba40ce4e1409380c7748a6c2b504d17
