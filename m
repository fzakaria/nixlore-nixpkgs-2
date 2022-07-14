From: "0xnook" <0xnook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Thu, 14 Jul 2022 18:58:49 +0000
Message-ID: <175379.rc921479348@nixpkgs.nixlore.dev>
In-Reply-To: <175379.rc921377363@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev> <175379.rc921377363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r921479348
X-GitHub-Login: 0xnook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -119,6 +119,8 @@ Use `configure.packages` instead.
> 
>  - The Redis module now disables RDB persistence when `services.redis.servers.<name>.save = []` instead of using the Redis default.
> 
> +- The `framesh` package has been added, which lets users interact with Web3 dapps.
> +

Removed release notes and squashed commits
