From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/honk: init
Date: Thu, 17 Aug 2023 20:57:13 +0000
Message-ID: <249765.rc1297744722@nixpkgs.nixlore.dev>
In-Reply-To: <249765.rc1297733669@nixpkgs.nixlore.dev>
References: <249765@nixpkgs.nixlore.dev> <249765.rc1297733669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249765#discussion_r1297744722
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -344,6 +344,7 @@ in {
>    hedgedoc = handleTest ./hedgedoc.nix {};
>    herbstluftwm = handleTest ./herbstluftwm.nix {};
>    homepage-dashboard = handleTest ./homepage-dashboard.nix {};
> +  honk = handleTest ./honk.nix {};

Done! Thanks for noticing me, I wasn't aware of this.
