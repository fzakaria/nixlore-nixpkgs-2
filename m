From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Sun, 31 Dec 2023 21:27:36 +0000
Message-ID: <198721.rc1438931017@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.44c0a794b874@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.44c0a794b874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1438931017
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19554,6 +19554,12 @@
> [...]
>      name = "Victor SENE";
>    };
> +  vsoch = {
> +    email = "contact@vsoch.com";
> +    github = "vsoch";
> +    githubId = 814322;
> +    name = "Vanessa Sochat";
> +  };

This should be it's own commit called `maintainers: add vsoch`
