From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make cudatoolkit 11.x and cudnn 8.x the default major versions [WIP]
Date: Mon, 21 Mar 2022 15:33:17 +0000
Message-ID: <164820.rc831244265@nixpkgs.nixlore.dev>
In-Reply-To: <164820.patch.4b3e45eb6735@nixpkgs.nixlore.dev>
References: <164820@nixpkgs.nixlore.dev> <164820.patch.4b3e45eb6735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164820#discussion_r831244265
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4621,7 +4621,7 @@ with pkgs;
>      cudnn_8_3_cudatoolkit_11;
>  
>    # TODO(samuela): This is old and should be upgraded to 8.3 at some point.

rm comment?
