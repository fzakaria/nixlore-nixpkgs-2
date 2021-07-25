From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Sun, 25 Jul 2021 09:49:32 +0000
Message-ID: <99323.c886175513@nixpkgs.nixlore.dev>
In-Reply-To: <99323@nixpkgs.nixlore.dev>
References: <99323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99323#issuecomment-886175513
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't forget to update the manual:
https://github.com/NixOS/nixpkgs/blob/a0b7bd69ac1ff18f6cfc501700b4607b8a47bed9/nixos/doc/manual/configuration/x-windows.xml#L147-L153

And the example for `services.xserver.videoDrivers`:
https://github.com/NixOS/nixpkgs/blob/a0b7bd69ac1ff18f6cfc501700b4607b8a47bed9/nixos/modules/services/x11/xserver.nix#L255
