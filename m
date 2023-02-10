From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.flit-scm: Fix src hash
Date: Fri, 10 Feb 2023 12:09:52 +0000
Message-ID: <215678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215678
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetcher params were changed in the previous commit (de08f0ba6dec), but the hash wasn't updated.

- Built on platform(s)
  - [x] x86_64-linux

cc @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215678
base-commit: 13e8ec1f2d7edafe6ae06cc09840a2187035bd0a
