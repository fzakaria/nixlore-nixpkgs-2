From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/top-level: convert to MD option docs
Date: Sun, 11 Sep 2022 14:58:36 +0000
Message-ID: <190787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190787
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently we missed those.

there's more non-md options in tests, but those don't seem worth converting because they'll never end up in any manual and don't contain any docbook anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190787
base-commit: 8a810b1a1611e7deaafc7b1bded2976b2a6ee5c2
