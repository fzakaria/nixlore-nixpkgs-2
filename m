From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bazel: init at 0.8.0
Date: Sat, 12 Aug 2023 06:34:02 +0000
Message-ID: <230459.rc1292114676@nixpkgs.nixlore.dev>
In-Reply-To: <230459.patch.faa21821a725@nixpkgs.nixlore.dev>
References: <230459@nixpkgs.nixlore.dev> <230459.patch.faa21821a725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230459#discussion_r1292114676
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13259,6 +13259,12 @@
> [...]
>      name = "Wei-Ming Yang";
>    };
> +  rickvanprim = {
> +    email = "me@rickvanprim.com";
> +    github = "rickvanprim";
> +    githubId = 13792812;
> +    name = "James Leitch";
> +  };

Can you please split this into a seperate commit, with subject `maintainers: add rickvanprim`?
