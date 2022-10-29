From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.243 -> 0.249
Date: Sat, 29 Oct 2022 16:11:00 +0000
Message-ID: <198473.rc1008723931@nixpkgs.nixlore.dev>
In-Reply-To: <198473.patch.0ea558b4ff7f@nixpkgs.nixlore.dev>
References: <198473@nixpkgs.nixlore.dev> <198473.patch.0ea558b4ff7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198473#discussion_r1008723931
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -45,15 +45,16 @@ let
> [...]
>      owner = "mamedev";
>      repo = "mame";
>      rev = "mame${builtins.replaceStrings [ "." ] [ "" ] version}";
> -    sha256 = "sha256-dUgYLNvgvolz9M0ySkGJIZjVMBQwejkxsZ6npg8rIqk=";
> +    sha256 = "sha256-im6y/E0pQxruX2kNXZLE3fHq+zXfsstnOoC1QvH4fd4=";
>    };
>  
> +

```suggestion
```
