From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Fri, 01 Sep 2023 05:46:47 +0000
Message-ID: <247766.c1702198758@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1702198758
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't at all see what would change RPATH of some `mesa.drivers` inside this PR, at least by just reading your comments and quick glance on changed .nix files.

BTW, when running on real HW, you'd (almost?) always get different OpenGL drivers than zink.
