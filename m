From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_netsurf:_3.9_=E2=86=92_3.10?=
Date: Thu, 27 Aug 2020 17:53:24 +0000
Message-ID: <96177.c682100105@nixpkgs.nixlore.dev>
In-Reply-To: <96177@nixpkgs.nixlore.dev>
References: <96177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96177#issuecomment-682100105
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The peeps at `#netsurf` on freenode said the following:

> `[02:59:55] <Kinnison>` samueldr: gtk2 is not *meant* to be on the way out, but we do default to gtk3 these days.  If there're issues with gtk2 then we need to work out how to fix them, so ideas welcome.
> `[03:52:22] <kyllikki>` samueldr: and the gtk stock icons are deprecated in GTK2 basically if there are missing icons in your setup the OS installation of GTK is missing a complete standard icon set. e.g. Debian ships https://packages.debian.org/buster/murrine-themes to provide such resources

Which would point toward something I had in mind, that it may be related to the current theme lacking the icon names desired.
