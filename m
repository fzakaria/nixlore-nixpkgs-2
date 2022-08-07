From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Sun, 07 Aug 2022 13:42:21 +0000
Message-ID: <185039.rc939670205@nixpkgs.nixlore.dev>
In-Reply-To: <185039.patch.12069dbecdd1@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.patch.12069dbecdd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r939670205
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10012,6 +10012,16 @@
> [...]
> +    email = "nix.contact-j9dw4d@froidmont.org";
> +
> +    github = "phfroidmont";
> +    githubId = 8150907;
> +    keys = [{
> +      fingerprint = "3AC6 F170 F011 33CE 393B  CD94 BE94 8AFD 7E78 73BE";
> +    }];
> +  };

please separate this out into its own commit `maintainers: add phfroidmont"
