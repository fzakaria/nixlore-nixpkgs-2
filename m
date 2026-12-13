From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] wordcraft: 0.18.1 -> 0.21.0 (#600749)
Date: Sun, 13 Dec 2026 06:49:32 +0000
Message-ID: <601716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601716
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213064932.8eKcGE5zCbsFE_2Txe00NciusB5EW0aSFE1LytbohNc@z>

Backport of #600749. Automatic backport failed.

Changelog: https://github.com/storytold/wordcraft/releases/tag/v0.21.0

release-26.11 is at 0.18.1, so this is 0.18.1 -> 0.21.0. Conflict resolved with the master version of the package (incl. the `set_startup_update_check(false)` substitution from 5b49f2e1db14).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601716
base-commit: d178853e02fef92a1be3e1b8b454e90b82356e07
