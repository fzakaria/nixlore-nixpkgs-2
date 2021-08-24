From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 24 Aug 2021 10:27:57 +0000
Message-ID: <135533.rc694723492@nixpkgs.nixlore.dev>
In-Reply-To: <135533.rc694717057@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev> <135533.rc694717057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#discussion_r694723492
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -238,4 +238,23 @@ rec {
>          allowSubstitutes = false;
>        });
>      });
> +

In another PR. This looks great.
