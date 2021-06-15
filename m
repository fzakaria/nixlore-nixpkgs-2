From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.5 -> 13.6
Date: Tue, 15 Jun 2021 00:38:17 +0000
Message-ID: <126258.rc651365864@nixpkgs.nixlore.dev>
In-Reply-To: <126258.patch.36048062444d@nixpkgs.nixlore.dev>
References: <126258@nixpkgs.nixlore.dev> <126258.patch.36048062444d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126258#discussion_r651365864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
> @@ -1,27 +1,30 @@
> [...]
>  , APScheduler
>  , buildPythonPackage
> +, cachetools
>  , certifi
>  , decorator
>  , fetchPypi
>  , future
>  , isPy3k

```suggestion
```
