From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snapper is failing to build on hydra
Date: Fri, 03 Jun 2022 05:11:55 +0000
Message-ID: <176055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176055
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure: https://hydra.nixos.org/build/178980804

Caused by recent upgrade to btrfs-progs 5.18: https://github.com/NixOS/nixpkgs/pull/174650

Tracked upstream at https://github.com/openSUSE/snapper/issues/725.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176055
