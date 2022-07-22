From: "N-Parsons" <N-Parsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter2: 6.10 -> 6.40
Date: Fri, 22 Jul 2022 12:19:13 +0000
Message-ID: <180681.c1192514704@nixpkgs.nixlore.dev>
In-Reply-To: <180681@nixpkgs.nixlore.dev>
References: <180681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180681#issuecomment-1192514704
X-GitHub-Login: N-Parsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxeaubrey, it looks like Gentoo had the same issue a while back: https://bugs.gentoo.org/723186

I've added [the patch used by Gentoo](https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=24688d64544b43f2c14be54531ad8764419dde09) and the package compiles again.
