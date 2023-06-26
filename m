From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Mon, 26 Jun 2023 14:10:12 +0000
Message-ID: <198269.rc1242267253@nixpkgs.nixlore.dev>
In-Reply-To: <198269.patch.12cea064d182@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev> <198269.patch.12cea064d182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#discussion_r1242267253
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4028,6 +4028,11 @@
> [...]
>        fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE";
>      }];
> +  dgollings = {
> +    email = "daniel.gollings+nixpkgs@gmail.com";
> +    github = "dgollings";
> +    githubId = 2032823;
> +    name = "Daniel Gollings";
>    };

it seems like you accidentally deleted a bracket from the entry above :(
