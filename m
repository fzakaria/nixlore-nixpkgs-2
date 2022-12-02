From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Fri, 02 Dec 2022 22:39:37 +0000
Message-ID: <203989.rc1038604989@nixpkgs.nixlore.dev>
In-Reply-To: <203989.rc1037549145@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.rc1037549145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1038604989
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -4,6 +4,7 @@
>  , genBytecode ? false
>  , bqn-path ? null
>  , mbqn-source ? null
> +, replxx ? true

I got it.
