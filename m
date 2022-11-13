From: "rodrgz" <rodrgz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: why is not compiled with release mesonFlags?
Date: Sun, 13 Nov 2022 23:04:20 +0000
Message-ID: <201058.c1312846894@nixpkgs.nixlore.dev>
In-Reply-To: <201058@nixpkgs.nixlore.dev>
References: <201058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201058#issuecomment-1312846894
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/systemd arch uses `-Dmode=release` https://github.com/archlinux/svntogit-packages/blob/de85bd896ddaf3fe1850e4a59d89e06af9ce10cb/systemd/trunk/PKGBUILD#L113

Fedora uses `-Dmode=release` too
https://src.fedoraproject.org/rpms/systemd/blob/rawhide/f/systemd.spec#_454
