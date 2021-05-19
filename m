From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1config: init at 0.21.0
Date: Wed, 19 May 2021 19:52:57 +0000
Message-ID: <123716.rc635540879@nixpkgs.nixlore.dev>
In-Reply-To: <123716.patch.8cd0c49ad2fe@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev> <123716.patch.8cd0c49ad2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716#discussion_r635540879
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2245,6 +2245,12 @@
> [...]
>      name = "Christoph-Simon Senjak";
>    };
> +  davewm = {
> +    name = "Dave Martin";
> +    email = "mail@davemartin.me";
> +    github = "davewm";
> +    githubId = 5785709;
> +  };

Separate commit: `maintainers: add <name>`
