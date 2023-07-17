From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drawio >=21.5.0 crashing on wayland
Date: Mon, 17 Jul 2023 12:39:31 +0000
Message-ID: <243934.c1638053297@nixpkgs.nixlore.dev>
In-Reply-To: <243934@nixpkgs.nixlore.dev>
References: <243934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243934#issuecomment-1638053297
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for opening this separate issue, but don't forget to mention `@alyssais`, the 2nd maintainers of the drawio package sweat_smile.
> 
> Personally, I think we should wait on [#238416 (comment)](https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1634245825) answer to decide what change should be made on the package.
> 
> For now, you can enable XWayland (I presume it isn't) or just overriding the electron package version as you mentioned as a temporary workaround.

Sorry I changed the pings :)
I've overridden electron as I prefer to XWayland as much as possible.
