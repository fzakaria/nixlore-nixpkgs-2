From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk_6: init at 6.0.0-rc.2
Date: Thu, 21 Oct 2021 09:57:33 +0000
Message-ID: <139187.rc733516011@nixpkgs.nixlore.dev>
In-Reply-To: <139187.rc733498545@nixpkgs.nixlore.dev>
References: <139187@nixpkgs.nixlore.dev> <139187.rc733498545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139187#discussion_r733516011
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -78,4 +78,36 @@ rec {
>        x86_64-darwin = "eca773f407314123fd5b2017f68520c0647651f53e546583c4145b596c230c42898b3e56355cd5ace76b793df4aca3cd7ff9142718c86eedeabbabb70b393d0e";
>      };
>    };
> +
> +  # 6.0 (RC)

Addressed in 8568ce473fc3a3dc57c43ad73fd71da12ffdfbc9

Thanks!
