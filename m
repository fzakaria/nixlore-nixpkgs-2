From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Thu, 24 Aug 2023 12:10:18 +0000
Message-ID: <247766.c1691558142@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1691558142
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [gnome-shell-extensions patch](https://github.com/NixOS/nixpkgs/blob/468cb5980b56d348979488a74a9b5de638400160/pkgs/desktops/gnome/core/gnome-shell-extensions/fix_gmenu.patch) no longer applies, according to [*Port Extensions to GNOME Shell 45*](https://gjs.guide/extensions/upgrading/gnome-shell-45.html#esm) a trivial rebase won't work in theory?

Edit: Pushed a seem-to-work fix.
