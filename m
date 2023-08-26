From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: Respect NIXOS_OZONE_WL
Date: Sat, 26 Aug 2023 09:40:47 +0000
Message-ID: <250182.c1694243926@nixpkgs.nixlore.dev>
In-Reply-To: <250182@nixpkgs.nixlore.dev>
References: <250182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250182#issuecomment-1694243926
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to add, here it is done a different way. It is not working then?
> 
> https://github.com/NixOS/nixpkgs/blob/01e73743e012c11bc7a3a6771e18633d0e643f0b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix#L18

They make a whole new derivation. I think that's overkill in this case.
