From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: accept build and host arguments
Date: Sat, 05 Aug 2023 06:21:47 +0000
Message-ID: <246690.c1666409228@nixpkgs.nixlore.dev>
In-Reply-To: <246690@nixpkgs.nixlore.dev>
References: <246690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246690#issuecomment-1666409228
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also,

> ```
> $ nixos image generate
> > This wizard generates an image-configuration.nix file in $PWD
> 
> > Where would you like to run the image?
> ```

Barf.  So we're not allowed to cross compile nixos installers noninteractively?
