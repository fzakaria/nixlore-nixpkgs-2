From: "yater" <yater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: create `/sbin` to link init
Date: Wed, 09 Aug 2023 15:09:34 +0000
Message-ID: <152818.c1671595771@nixpkgs.nixlore.dev>
In-Reply-To: <152818@nixpkgs.nixlore.dev>
References: <152818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152818#issuecomment-1671595771
X-GitHub-Login: yater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll be closing it since the author isn't responding and pushing by repo maintainers is disabled. Feel free to reopen this once you have time to apply the suggested change.

sorry! (i am not a big  committer. i am more a kind of (user and) organizer. (i care more about registering a stand for nixos like at froscon than my own pull requests. ;-) damn! :-D :-/ )

> @yater are you still interested in getting this merged?

yes? (i just think that is necessary if this is going to work right. if anyone disagrees, then it does not need to be merged.)

btw: (since 2022) there is no longer a need for this template (lxc-container) to be used on pve (proxmox virtual environment). there is [proxmox-lxc.nix](https://github.com/NixOS/nixpkgs/commits/master/nixos/modules/virtualisation/proxmox-lxc.nix).
