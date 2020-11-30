From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: add update script
Date: Mon, 30 Nov 2020 18:47:29 +0000
Message-ID: <105296.rc532820728@nixpkgs.nixlore.dev>
In-Reply-To: <105296.rc532125313@nixpkgs.nixlore.dev>
References: <105296@nixpkgs.nixlore.dev> <105296.rc532125313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105296#discussion_r532820728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
> @@ -0,0 +1,58 @@
> +{
> +  "x86_64-linux": {
> +    "alpha": {

I wouldn't call it by the interal api names just to make it easier for everyone. Does not really matter.

They called it really weird on their API page (https://factorio.com/api/latest-releases) because alpha is basically the full game which makes no sense. Everything else is logical.

BTW you don't need to explain Factorio to me. I played almost as many hours as nixpkgs has open PRs. 🕹️
