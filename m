From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgt: 2021-04-07 -> 2023-06-03
Date: Wed, 07 Jun 2023 17:57:09 +0000
Message-ID: <235849.rc1221977537@nixpkgs.nixlore.dev>
In-Reply-To: <235849.patch.c613cd410243@nixpkgs.nixlore.dev>
References: <235849@nixpkgs.nixlore.dev> <235849.patch.c613cd410243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235849#discussion_r1221977537
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kgt/default.nix b/pkgs/development/tools/kgt/default.nix
> @@ -2,14 +2,14 @@
> [...]
>      owner = "katef";
>      repo = "kgt";
> -    # 2021-04-07, no version tags (yet)
> -    rev = "a7cbc52d368e413a3f1212c0fafccc05b2a42606";
> -    sha256 = "1x6q30xb8ihxi26rzk3s2hqd827fim4l4wn3qq252ibrwcq6lqyj";
> +    # 2023-06-03, no version tags (yet)
> +    rev = "dc881796aa691f1fddb1d01ec77216b34fe8134d";
> +    sha256 = "sha256-Az5995/eGUHFL1C1WAdgh1td3goHUYgzWFeVFz2zb8g=";

```suggestion
    hash = "sha256-Az5995/eGUHFL1C1WAdgh1td3goHUYgzWFeVFz2zb8g=";
```
