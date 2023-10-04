From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `gnu = true;` fails due to `services.xserver.startGnuPGAgent` no longer being an option.
Date: Wed, 04 Oct 2023 14:16:57 +0000
Message-ID: <258877.c1746972040@nixpkgs.nixlore.dev>
In-Reply-To: <258877@nixpkgs.nixlore.dev>
References: <258877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258877#issuecomment-1746972040
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having had a look at that module (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/gnu.nix), IMO it should just be removed.
> 
> lsh? really?

The module in general looks outdated and incomplete. I share the opinion of either dropping it or actually correcting and finishing it. 😅
