From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fwupd:_1.7.1_=E2=86=92_1.7.2?=
Date: Thu, 25 Nov 2021 17:55:11 +0000
Message-ID: <147032.r816225080@nixpkgs.nixlore.dev>
In-Reply-To: <147032@nixpkgs.nixlore.dev>
References: <147032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147032#pullrequestreview-816225080
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

arch didn't do anything special for this update
https://github.com/archlinux/svntogit-community/commit/3789a2c0a20124a94f8c7ff3cbfb946f9ae2a732#diff-3e341d2d9c67be01819b25b25d5e53ea3cdf3a38d28846cda85a195eb9b7203a

Result of `nixpkgs-review pr 147032` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  9 packages built:

- fwupd
- gnome-firmware-updater
- gnome.gnome-software
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- pantheon.elementary-greeter
- pantheon.switchboard-plug-about
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
