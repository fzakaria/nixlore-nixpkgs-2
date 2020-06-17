From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] GZDoom 4.3.3 -> 4.4.2
Date: Wed, 17 Jun 2020 21:42:49 +0000
Message-ID: <90690.c645640772@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690#issuecomment-645640772
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Derpford and congratulations on your first pull request! You are welcome! :-)

I also don't know about home-manager, but you can test your update by:

    nix-shell -I nixpkgs=https://github.com/Derpford/nixpkgs/archive/patch-1.tar.gz -p gzdoom

I'll do this now and report back my findings. :-)
