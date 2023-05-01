From: "WAUthethird" <WAUthethird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher-ce: init at 1.4.5
Date: Mon, 01 May 2023 02:01:27 +0000
Message-ID: <229146.c1529246823@nixpkgs.nixlore.dev>
In-Reply-To: <229146@nixpkgs.nixlore.dev>
References: <229146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229146#issuecomment-1529246823
X-GitHub-Login: WAUthethird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Builds fine for me but I'm getting a white screen and Chinese menus? My driver is radeonsi.
> 
> I did change the language on first launch. Looks like the default language is Chinese because it's sorted alphabetically: [WAUthethird/Marble-Marcher-Community-Edition#51](https://github.com/WAUthethird/Marble-Marcher-Community-Edition/issues/51)
> 
> The white screen is definitely not normal, you should be seeing some fractals. I'm using nvidia

Thanks for working on this. I've made a small change to make English the default in the selector.
