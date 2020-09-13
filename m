From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: Fix 404 error by using git instead
Date: Sun, 13 Sep 2020 11:04:49 +0000
Message-ID: <97894.c691656826@nixpkgs.nixlore.dev>
In-Reply-To: <97894@nixpkgs.nixlore.dev>
References: <97894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97894#issuecomment-691656826
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan I have no idea if the individual file download links are stable in gitlab.

It seems like I could potentially use https://salsa.debian.org/installer-team/busybox/-/raw/debian/1%251.30.1-6/debian/tree/busybox-udeb/etc/udhcpc/default.script

What do you think? Should I try to use that instead?
