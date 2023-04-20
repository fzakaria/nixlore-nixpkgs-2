From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] typst-fmt: init at unstable-2023-04-16
Date: Thu, 20 Apr 2023 01:08:09 +0000
Message-ID: <226469.rc1171982102@nixpkgs.nixlore.dev>
In-Reply-To: <226469.r1393067368@nixpkgs.nixlore.dev>
References: <226469@nixpkgs.nixlore.dev> <226469.r1393067368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226469#discussion_r1171982102
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5563,6 +5563,12 @@
> [...]
>      }];
>    };
> +  geri1701 = {
> +    email = "geri@sdf.org";
> +    github = "geri1701";
> +    githubId = 67984144;
> +    name = "Gerhard Schwanzer";
> +  };

Please add the maintainer in a separate commit.
