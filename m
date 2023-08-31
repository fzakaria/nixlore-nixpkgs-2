From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meme-bingo-web: init at 0.2.0
Date: Thu, 31 Aug 2023 21:26:44 +0000
Message-ID: <252600.rc1312304399@nixpkgs.nixlore.dev>
In-Reply-To: <252600.patch.ee2157c015e1@nixpkgs.nixlore.dev>
References: <252600@nixpkgs.nixlore.dev> <252600.patch.ee2157c015e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252600#discussion_r1312304399
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1245,6 +1245,7 @@
>    ./services/web-apps/matomo.nix
>    ./services/web-apps/mattermost.nix
>    ./services/web-apps/mediawiki.nix
> +  ./services/web-apps/meme-bingo-web.nix

Split the files defining the NixOS module in a separate commit.
