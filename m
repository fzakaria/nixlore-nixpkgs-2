From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add rutorrent service
Date: Sun, 11 Feb 2024 22:50:35 +0000
Message-ID: <216713.c1937901456@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713#issuecomment-1937901456
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried this branch. What's a minimal configuration for making the webui work?
> 
> ```nix
> services.rutorrent.enable = true;
> services.rtorrent.enable = true;
> ```
> 
> Don't seem to cut it, no http server seems to be listening

I will dig out the config I used but like i said above I will try to fix this up in the comming days or admit defeat, lets see
