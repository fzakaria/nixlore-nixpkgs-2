From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 8.5.0 -> 8.5.0
Date: Fri, 08 Jul 2022 14:53:46 +0000
Message-ID: <180647.c1179079281@nixpkgs.nixlore.dev>
In-Reply-To: <180647@nixpkgs.nixlore.dev>
References: <180647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180647#issuecomment-1179079281
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah the commit message doesn't look right so maybe a squash merge is needed, looks like libvirt does handle the update of perlPackages.SysVirt :thinking: 

https://github.com/NixOS/nixpkgs/blob/5b76c7198927d7802a5eb7973bf309f570dd5d14/pkgs/development/libraries/libvirt/default.nix#L341
