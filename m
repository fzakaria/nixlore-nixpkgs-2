From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Sun, 27 Mar 2022 13:48:53 +0000
Message-ID: <160343.c1079935756@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1079935756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Also`nixosTests.gnome` broke (and `.gnome-xorg`), blocking `nixos-unstable` channel.  I can confirm locally on that commit.    I haven't been able to retry on latest master, as many binaries are missing there so far (webkitgtk in particular).
