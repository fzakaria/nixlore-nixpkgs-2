From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: add updateScript
Date: Mon, 20 Sep 2021 12:09:35 +0000
Message-ID: <138547.rc712106860@nixpkgs.nixlore.dev>
In-Reply-To: <138547.rc711806597@nixpkgs.nixlore.dev>
References: <138547@nixpkgs.nixlore.dev> <138547.rc711806597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138547#discussion_r712106860
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/update.sh b/pkgs/tools/virtualization/linode-cli/update.sh
> @@ -0,0 +1,23 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl yq-go

Done.
