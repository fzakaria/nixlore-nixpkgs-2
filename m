From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python minor package set update
Date: Sun, 10 Oct 2021 23:26:52 +0000
Message-ID: <141037.rc725716287@nixpkgs.nixlore.dev>
In-Reply-To: <141037.rc725671443@nixpkgs.nixlore.dev>
References: <141037@nixpkgs.nixlore.dev> <141037.rc725671443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141037#discussion_r725716287
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
> @@ -12,11 +12,11 @@ buildPythonPackage (rec {
>    # there's a clear path forward. See
>    # https://github.com/elastic/elasticsearch-py/issues/1639 for more
>    # info.
> -  version = "7.13.1";
> +  version = "7.15.0";

Yay. Dropped the update.
