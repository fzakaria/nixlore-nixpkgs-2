From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher-ce: init at 1.4.5
Date: Sun, 30 Apr 2023 17:12:05 +0000
Message-ID: <229146.c1529082935@nixpkgs.nixlore.dev>
In-Reply-To: <229146@nixpkgs.nixlore.dev>
References: <229146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229146#issuecomment-1529082935
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds fine for me but I'm getting a white screen and Chinese menus? My driver is radeonsi.

I did change the language on first launch. Looks like the default language is Chinese because it's sorted alphabetically:
https://github.com/WAUthethird/Marble-Marcher-Community-Edition/issues/51

The white screen is definitely not normal, you should be seeing some fractals.
I'm using nvidia
