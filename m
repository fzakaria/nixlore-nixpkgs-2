From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: init at 2.6.3
Date: Thu, 05 Nov 2020 11:27:32 +0000
Message-ID: <99761.rc517980040@nixpkgs.nixlore.dev>
In-Reply-To: <99761.rc500399625@nixpkgs.nixlore.dev>
References: <99761@nixpkgs.nixlore.dev> <99761.rc500399625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99761#discussion_r517980040
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, fetchurl
> +, unzip
> +, jdk
> +, ant
> +, jre
> +, makeWrapper
> +, runCommand
> +, key

That's true. Doesn't mean this package can't do better, but I'll leave it up to you.

EDIT: tone :)
