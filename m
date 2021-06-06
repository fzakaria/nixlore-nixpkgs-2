From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/test-driver: cleanup "dead" code
Date: Sun, 06 Jun 2021 16:12:16 +0000
Message-ID: <125971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125971
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no real existing code path that runs 
the `create_startcommand` method.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125971
base-commit: 6d1934ae67198fda888f01d1642d8bd3cbe14bbb
