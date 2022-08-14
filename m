From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: default runUsingSystemd to on
Date: Sun, 14 Aug 2022 15:50:38 +0000
Message-ID: <184163.c1214404472@nixpkgs.nixlore.dev>
In-Reply-To: <184163@nixpkgs.nixlore.dev>
References: <184163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184163#issuecomment-1214404472
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I could look into doing that at some point.

Perhaps it would be nice to have some NixOS options to properly start a plasma5+i3 session, that would also mask the kwin service.

On Wayland, plama5+I3 (or sway) is not a thing AFAIK. I wonder what path that is going to go down in the future. For now I'll stay on X11.
