From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.raspberryPi.uboot: add Raspberry Pi 4 support
Date: Tue, 15 Aug 2023 09:20:55 +0000
Message-ID: <207970.c1678644717@nixpkgs.nixlore.dev>
In-Reply-To: <207970@nixpkgs.nixlore.dev>
References: <207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207970#issuecomment-1678644717
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are deprecating _all_ `boot.loader.raspberrypi` options.
> 
> They were de-facto the moment they stopped working like one would expect.
> 
> It's, like, my opinion, but I personally think that adding that only to be removed in may/june next year isn't a good idea.
> 
> All the options work on the same semantics, and are are YMMV under the same conditions. If `config.txt` wouldn't be updated, it also wouldn't update U-Boot.

Thanks for the heads-up, makes sense. I'll close this.
