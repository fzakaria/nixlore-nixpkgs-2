From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minecraft-server: package major versions
Date: Sat, 11 Dec 2021 07:16:55 +0000
Message-ID: <150197.rc767103698@nixpkgs.nixlore.dev>
In-Reply-To: <150197.patch.ed372d6901fc@nixpkgs.nixlore.dev>
References: <150197@nixpkgs.nixlore.dev> <150197.patch.ed372d6901fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150197#discussion_r767103698
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30415,7 +30415,25 @@ with pkgs;
> [...]
> +    minecraft-server_1_12
> +    minecraft-server_1_13
> +    minecraft-server_1_14
> +    minecraft-server_1_15
> +    minecraft-server_1_16
> +    minecraft-server_1_17
> +    minecraft-server_1_18
> +    minecraft-server;

Is there a better way to do this?
