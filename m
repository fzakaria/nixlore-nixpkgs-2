From: "LiquidZulu" <LiquidZulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing from 22.11 to 23.05 has broken libGL
Date: Thu, 15 Jun 2023 15:02:01 +0000
Message-ID: <237938.c1593243125@nixpkgs.nixlore.dev>
In-Reply-To: <237938@nixpkgs.nixlore.dev>
References: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938#issuecomment-1593243125
X-GitHub-Login: LiquidZulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it is: https://github.com/LiquidZulu/.nixcfg

I have been updating the lock files (edit: `nix flake update ~/.nixcfg`) prior to rebuilding (edit: `sudo nixos-rebuild switch --flake ~/.nixcfg`) but perhaps I have made a mistake elsewhere
