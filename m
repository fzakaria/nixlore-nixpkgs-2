From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 18:39:42 +0000
Message-ID: <227753.rc1175656846@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1175627818@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1175627818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1175656846
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      };
> +    };
> +    "x86_64-darwin" = {
> +      platform = "darwin-x86-64";
> +      hashes = {
> +        "8.0" = "0bqgb8wlfjpx9pdh2arx7dhlrx6mfnyid0kf8jyv48afqcgbjqny";
> +        "8.1" = "0mj663ghwq0zkiqbjgb4g08jcijjz24c055rns36b5kgaf4sjvfd";
> +        "8.2" = "1i1bk3yiw3dk8p3yf11g7g90bfyb7r31f58c7bhn6vqkdw6r4prm";

Yes, darwin x86_64 of relay does not exist
