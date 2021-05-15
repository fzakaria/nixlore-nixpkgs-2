From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zprint: init at 1.1.2
Date: Sat, 15 May 2021 20:56:40 +0000
Message-ID: <123150.rc633005198@nixpkgs.nixlore.dev>
In-Reply-To: <123150.patch.2d98c76a380c@nixpkgs.nixlore.dev>
References: <123150@nixpkgs.nixlore.dev> <123150.patch.2d98c76a380c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123150#discussion_r633005198
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9481,6 +9481,12 @@
> [...]
>      name = "Steve Elliott";
>    };
> +  stelcodes = {
> +    email = "stel@stel.codes";
> +    github = "stelcodes";
> +    githubId = 22163194;
> +    name = "Stel Abrego";
> +  };

This goes into a separate commit: `maintainers: add stelcodes`
