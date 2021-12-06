From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.9.13.2 -> 1.9.14; libretro: unstable-2021-11-22 -> unstable-2021-12-06
Date: Mon, 06 Dec 2021 22:07:15 +0000
Message-ID: <149114.rc763436521@nixpkgs.nixlore.dev>
In-Reply-To: <149114.patch.50d554c765fd@nixpkgs.nixlore.dev>
References: <149114@nixpkgs.nixlore.dev> <149114.patch.50d554c765fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149114#discussion_r763436521
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -674,7 +659,6 @@ in
>  
>    pcsx2 = mkLibRetroCore {
>      core = "pcsx2";
> -    version = "unstable-2021-11-27";

No more version for this guy?
