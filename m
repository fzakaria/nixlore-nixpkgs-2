From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subprocess-tee: init at 0.3.2
Date: Sun, 18 Jul 2021 19:50:10 +0000
Message-ID: <130576.rc671889021@nixpkgs.nixlore.dev>
In-Reply-To: <130576.patch.268e92bde00a@nixpkgs.nixlore.dev>
References: <130576@nixpkgs.nixlore.dev> <130576.patch.268e92bde00a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130576#discussion_r671889021
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8608,6 +8608,12 @@
> [...]
>      name = "Steve Purcell";
>    };
> +  putchar = {
> +    email = "slim.cadoux@gmail.com";
> +    github = "putchar";
> +    githubId = 8208767;
> +    name = "Slim Cadoux";
> +  };

Separate commit: `maintainers: add putchar`
