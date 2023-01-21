From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gaiad package to support cosmos network transactions
Date: Sat, 21 Jan 2023 05:55:07 +0000
Message-ID: <210491.rc1083248699@nixpkgs.nixlore.dev>
In-Reply-To: <210491.patch.fe24c2eaefe4@nixpkgs.nixlore.dev>
References: <210491@nixpkgs.nixlore.dev> <210491.patch.fe24c2eaefe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210491#discussion_r1083248699
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7034,6 +7034,12 @@
> [...]
>      name = "Josh van Leeuwen";
>    };
> +  jovalie = {
> +    email = "jovalie@proton.me";
> +    github = "jovalie";
> +    githubId = 18274535;
> +    name = "Joan Puteri Zheng";
> +  };

can you break this out as a separate commit?
