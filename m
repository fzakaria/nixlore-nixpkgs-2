From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jrsonnet: init at 0.3.8
Date: Sat, 19 Jun 2021 06:17:25 +0000
Message-ID: <127401.rc654755604@nixpkgs.nixlore.dev>
In-Reply-To: <127401.patch.8aa74b8fa00f@nixpkgs.nixlore.dev>
References: <127401@nixpkgs.nixlore.dev> <127401.patch.8aa74b8fa00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127401#discussion_r654755604
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5653,6 +5653,16 @@
> [...]
> +    github = "CertainLach";
> +    githubId = 6235312;
> +    keys = [{
> +      longkeyid = "rsa3072/40B5D6948143175F";
> +      fingerprint = "323C 95B5 DBF7 2D74 8570  C0B7 40B5 D694 8143 175F";
> +    }];
> +    name = "Yaroslav Bolyukin";
> +  };

separate commit: `maintainers: add lach`
