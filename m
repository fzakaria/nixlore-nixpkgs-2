From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vdirsyncer: why is there a default plus a stable?
Date: Fri, 06 Nov 2020 16:42:03 +0000
Message-ID: <103026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103026
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Currently, there is a [default](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/vdirsyncer/default.nix), which points to an upstream commit from 2018, and a [stable](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/vdirsyncer/stable.nix), which points to the latest release, from 2020-07-09.

Why not have only default, pointing to the release?
I can do a PR, if wanted.

**Notify maintainers**

Pinging the maintainer and the people that made the last few commits:
@loewenheim @DamienCassou @marsam @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103026
