From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs service
Date: Thu, 29 Jul 2021 17:18:35 +0000
Message-ID: <131771.c889322593@nixpkgs.nixlore.dev>
In-Reply-To: <131771@nixpkgs.nixlore.dev>
References: <131771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131771#issuecomment-889322593
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like that isn't even being used 
> https://github.com/NixOS/nixpkgs/blob/3936313b1f13c198ee1ae56009db55fd6a87ab02/nixos/modules/services/editors/emacs.nix#L86

Yes, the module somewhere broke. More precisely something broke after Upgrades Glibc
