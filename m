From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 22 Sep 2020 16:49:41 +0000
Message-ID: <91291.rc492887455@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc491073777@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc491073777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r492887455
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -1,4 +1,4 @@
> -{ pkgs, lib }:
> +{ pkgs }:
>  
>  with pkgs;

The missing bits there are only FRidh's review and (probably) acceptance of my last patch.

In the future, I will isolate my PRs.
