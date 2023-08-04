From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdiskusage: init at 1.60
Date: Fri, 04 Aug 2023 19:18:13 +0000
Message-ID: <246950.rc1284766451@nixpkgs.nixlore.dev>
In-Reply-To: <246950.patch.e7cc30e924b5@nixpkgs.nixlore.dev>
References: <246950@nixpkgs.nixlore.dev> <246950.patch.e7cc30e924b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246950#discussion_r1284766451
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5853,6 +5853,11 @@
>      githubId = 17859309;
>      name = "Fuzen";
>    };
> +  fuzzdk = {

Put this in a separate commit (no need for a new PR).
