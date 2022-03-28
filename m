From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost178: init at 1.78.0
Date: Mon, 28 Mar 2022 11:24:59 +0000
Message-ID: <161568.rc836323049@nixpkgs.nixlore.dev>
In-Reply-To: <161568.patch.4de2c2a00c92@nixpkgs.nixlore.dev>
References: <161568@nixpkgs.nixlore.dev> <161568.patch.4de2c2a00c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161568#discussion_r836323049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16104,11 +16104,12 @@ with pkgs;
> [...]
>      boost177
> +    boost178
>    ;
>  
>    boost15x = boost159;
>    boost16x = boost169;
> -  boost17x = boost177;
> +  boost17x = boost178;

```suggestion
  boost17x = boost177;
```
