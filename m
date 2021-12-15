From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.21.2 -> 1.0.1
Date: Wed, 15 Dec 2021 15:42:56 +0000
Message-ID: <150807.c994913990@nixpkgs.nixlore.dev>
In-Reply-To: <150807@nixpkgs.nixlore.dev>
References: <150807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150807#issuecomment-994913990
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That shouldn't be true. I've checked status.nixos.org and took commit `8b4ef37d967d` from `nixos-unstable-small`. I think it has something due to, that I'm not on NixOS, that I have to use Windows WSL / Alpine / Nix 2.5. Probably the missing systemd is the key point, but I'm not sure.

Your linux distribution should not make any difference as long as its an architecture build by hydra.
