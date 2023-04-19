From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.21.0 -> 1.22.0
Date: Wed, 19 Apr 2023 12:35:45 +0000
Message-ID: <226283.c1514659380@nixpkgs.nixlore.dev>
In-Reply-To: <226283@nixpkgs.nixlore.dev>
References: <226283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226283#issuecomment-1514659380
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this PR to current nixpkgs-unstable, built `firefox-wayland` and `sway` (x86-64-linux), and pushed both to https://pr-226283.cachix.org/ 
Sadly, my Cachix acc is 5Gb only (and already full), so this cache won't stand long...

But, running this version of Firefox inside this version of Sway seems to have worked fine for me.
