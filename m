From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.05] pkgs-lib: fix JSON, YAML and TOML cross-compilation
Date: Sun, 17 Jul 2022 19:21:58 +0000
Message-ID: <181876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181876
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/178293 for release-22.05.

CC: @lopsided98, @bjornfor, @Mindavi, @minijackson 

(Tested for building for armv6l from x86_64).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181876
base-commit: 4c288839a3cdd0060906be3775ad576ba715eed7
