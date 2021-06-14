From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erigon 2021-08-01
Date: Mon, 14 Jun 2021 13:00:37 +0000
Message-ID: <126750.rc650925205@nixpkgs.nixlore.dev>
In-Reply-To: <126750.patch.a74eaeba5a3b@nixpkgs.nixlore.dev>
References: <126750@nixpkgs.nixlore.dev> <126750.patch.a74eaeba5a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126750#discussion_r650925205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -20,6 +20,11 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  ## Backward Incompatibilities
>  
> +* The `erigon` ethereum node has moved to a new database format in `2021-05-04`, and
> +  requires a full resync
> +
> +* The `turbo-geth` package has been renamed to `erigon`
> +

```suggestion

```
