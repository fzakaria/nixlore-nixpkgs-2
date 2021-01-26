From: "troydm" <troydm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8192eu: 4.4.1.20200620 -> unstable-2021-01-11
Date: Tue, 26 Jan 2021 10:26:11 +0000
Message-ID: <110786.c767449614@nixpkgs.nixlore.dev>
In-Reply-To: <110786@nixpkgs.nixlore.dev>
References: <110786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110786#issuecomment-767449614
X-GitHub-Login: troydm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patrykf03 why did you changed the version to '   version = "unstable-2021-01-11";  '  ?  
Correct version would be version = "4.4.1.20210111", please don't break version lineage for this package, besides the point that this driver is pretty much stable :)
