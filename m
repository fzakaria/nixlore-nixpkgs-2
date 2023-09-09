From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachier: init at 2.2.1
Date: Sat, 09 Sep 2023 17:19:11 +0000
Message-ID: <254252.rc1320612279@nixpkgs.nixlore.dev>
In-Reply-To: <254252.patch.0996a248c55e@nixpkgs.nixlore.dev>
References: <254252@nixpkgs.nixlore.dev> <254252.patch.0996a248c55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254252#discussion_r1320612279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachier/default.nix b/pkgs/development/python-modules/cachier/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "test_next_time_applies_dynamically"
> +    "test_wait_for_calc_"
> +    "test_precache_value"
> +    "test_ignore_self_in_methods"
> +    "test_mongo_index_creation"
> +    "test_mongo_core"
> +
> +    # nah

```suggestion
    # don't test formatting
```
or something like that
