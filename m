From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: 2021-06-21 -> 2022-08-01
Date: Mon, 01 Aug 2022 20:25:54 +0000
Message-ID: <184496.rc934885296@nixpkgs.nixlore.dev>
In-Reply-To: <184496.patch.41b1f5403e1f@nixpkgs.nixlore.dev>
References: <184496@nixpkgs.nixlore.dev> <184496.patch.41b1f5403e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184496#discussion_r934885296
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
> @@ -1,16 +1,17 @@
> [...]
> -  month = "06";
> -  day = "21";
> +  year = "22";
> +  month = "08";
> +  day = "01";
>    version = "20${year}-${month}-${day}";
> -  rev = "cd26dbe64c9b14418f0b2d826a38a35c6bf8a270";
> +  rev = "";

seems unused
