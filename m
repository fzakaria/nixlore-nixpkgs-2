From: "penglei" <penglei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot: disk partition temporary mounting leaked
Date: Wed, 07 Sep 2022 02:43:06 +0000
Message-ID: <187072.c1238844146@nixpkgs.nixlore.dev>
In-Reply-To: <187072@nixpkgs.nixlore.dev>
References: <187072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187072#issuecomment-1238844146
X-GitHub-Login: penglei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't have an empty disk, but I want to re-format
> 
> That's exactly what `NIXOS_LUSTRATE` is for.

Wow!  I tried to install NixOS from an existing Linux via NIXOS_LUSTRATE config, the whole installing process went very well and easily.
