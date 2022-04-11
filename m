From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.quart: init at 0.15.1
Date: Mon, 11 Apr 2022 08:57:50 +0000
Message-ID: <129864.rc847097878@nixpkgs.nixlore.dev>
In-Reply-To: <129864@nixpkgs.nixlore.dev>
References: <129864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129864#discussion_r847097878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, click
> +, aiofiles
> +, werkzeug
> +, jinja2
> +, hypercorn
> +, itsdangerous
> +, blinker
> +, hypothesis

```suggestion
, hypothesis
, mock
```
