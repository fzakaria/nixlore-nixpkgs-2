From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Sun, 14 May 2023 19:49:19 +0000
Message-ID: <231684.rc1193200037@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1193200037
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,400 @@
> [...]
> +        };
> +      };
> +      default = {};
> +      description = mdDoc ''
> +        pretalx configuration as a Nix attribute set. All settings can also be passed
> +        from the environment.
> +
> +        See https://docs.pretalx.org/administrator/configure.html for possible options.

```suggestion
        See <https://docs.pretalx.org/administrator/configure.html> for possible options.
```
