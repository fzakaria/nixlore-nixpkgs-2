From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btc1: remove
Date: Tue, 03 Nov 2020 20:41:51 +0000
Message-ID: <102652.rc516943319@nixpkgs.nixlore.dev>
In-Reply-To: <102652.patch.dc0f5ed6d20b@nixpkgs.nixlore.dev>
References: <102652@nixpkgs.nixlore.dev> <102652.patch.dc0f5ed6d20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102652#discussion_r516943319
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -65,6 +65,7 @@ mapAliases ({
>    bittorrentSync = throw "bittorrentSync has been deprecated by resilio-sync."; # added 2019-06-03
>    bittorrentSync14 = throw "bittorrentSync14 has been deprecated by resilio-sync."; # added 2019-06-03
>    bittorrentSync20 = throw "bittorrentSync20 has been deprecated by resilio-sync."; # added 2019-06-03
> +  btc1 = throw "btc1 has been removed, it was abandonned by upstream"; # added 2020-11-03

abandoned with one n
