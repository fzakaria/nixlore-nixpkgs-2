From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: remove mesa dependency on darwin
Date: Wed, 21 Jun 2023 08:48:16 +0000
Message-ID: <238917.rc1236642338@nixpkgs.nixlore.dev>
In-Reply-To: <238917.patch.4540dccd9b17@nixpkgs.nixlore.dev>
References: <238917@nixpkgs.nixlore.dev> <238917.patch.4540dccd9b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238917#discussion_r1236642338
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16598,6 +16598,12 @@
>      githubId = 9413924;
>      name = "Thorsten Weber";
>    };
> +  twesterhout = {

Would you please do this in a separate commit titled `maintainers: add twesterhout`? Thanks!
