From: "justin-gerhardt" <justin-gerhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 5.3.0 -> 5.6.1
Date: Thu, 16 Jul 2020 05:57:03 +0000
Message-ID: <90254.c659176930@nixpkgs.nixlore.dev>
In-Reply-To: <90254@nixpkgs.nixlore.dev>
References: <90254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90254#issuecomment-659176930
X-GitHub-Login: justin-gerhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are the manual build steps necessary? The [Arch AUR version](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=stm32cubemx) of this package uses a version derived url from ST.
I've created my own version of the update using that url and everything seems to work fine.
2370ca0b26983762b5fd71ea041d4b205836ca1b
