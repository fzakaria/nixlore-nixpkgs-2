From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS snapshot dir not accessible in non-root `neededForBoot` mounts
Date: Thu, 03 Oct 2024 06:31:49 +0000
Message-ID: <257505.c2390629206@nixpkgs.nixlore.dev>
In-Reply-To: <257505@nixpkgs.nixlore.dev>
References: <257505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257505#issuecomment-2390629206
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For what it’s worth, this _seems_ to not be a problem with `boot.initrd.systemd.enable = true` (I haven’t A/B tested it yet, but I recently changed and no longer have that problem—or a lot of other issues tbh.)

~I am also using systems on all of my hosts, so that could be the reason that I wasn't able to reproduce it.~
