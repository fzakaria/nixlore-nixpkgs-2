From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wootility: 3.5.12 -> 4.4.5
Date: Fri, 19 Aug 2022 20:10:03 +0000
Message-ID: <178119.rc950528000@nixpkgs.nixlore.dev>
In-Reply-To: <178119.patch.0add7c09014a@nixpkgs.nixlore.dev>
References: <178119@nixpkgs.nixlore.dev> <178119.patch.0add7c09014a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178119#discussion_r950528000
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wootility/default.nix b/pkgs/tools/misc/wootility/default.nix
> @@ -7,14 +7,14 @@
>  }:
>  let
>    pname = "wootility";
> -  version = "3.5.12";
> +  version = "4.4.5";

This is currently the most up-to-date version.

```suggestion
  version = "4.4.9";
```
