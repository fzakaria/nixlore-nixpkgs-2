From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Fri, 18 Mar 2022 13:57:04 +0000
Message-ID: <164712.rc830024713@nixpkgs.nixlore.dev>
In-Reply-To: <164712.patch.ad2e516c0991@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.patch.ad2e516c0991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r830024713
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/binary-hashes.nix b/pkgs/development/python-modules/pytorch/binary-hashes.nix
> @@ -48,4 +48,51 @@ version : builtins.getAttr version {
>        hash = "sha256-7qZ17AHsS0oGVf0phPFmpco7kz2uatTrTlLrpwJtwXY=";
>      };
>    };

I kept the previous pytorch 1.10.0 binary hashes around, but I'm happy to delete them if that is the correct workflow.
