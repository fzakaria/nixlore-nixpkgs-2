From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bitbucket: reintroduce
Date: Fri, 11 Feb 2022 23:27:13 +0000
Message-ID: <159374.rc805068360@nixpkgs.nixlore.dev>
In-Reply-To: <159374.patch.d992d4e3e677@nixpkgs.nixlore.dev>
References: <159374@nixpkgs.nixlore.dev> <159374.patch.d992d4e3e677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159374#discussion_r805068360
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -144,6 +144,15 @@
>      "vendorSha256": null,
>      "version": "1.12.2"
>    },
> +  "bitbucket": {
> +    "owner": "DrFaust92",
> +    "provider-source-address": "registry.terraform.io/nixpkgs/bitbucket",

This doesn't exist on the terraform registry?
