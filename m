From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 14:08:49 +0000
Message-ID: <148541.rc762430255@nixpkgs.nixlore.dev>
In-Reply-To: <148541.r823272118@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.r823272118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762430255
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -658,6 +659,7 @@ in
>        moonraker = 320;
>        distcc = 321;
>        webdav = 322;
> +      asf = 323;

Same as above comment about `uid`.
