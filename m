From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: init at 4.20230120.0
Date: Mon, 14 Nov 2022 13:57:11 +0000
Message-ID: <194841.rc1021574862@nixpkgs.nixlore.dev>
In-Reply-To: <194841.patch.b2c893d76838@nixpkgs.nixlore.dev>
References: <194841@nixpkgs.nixlore.dev> <194841.patch.b2c893d76838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194841#discussion_r1021574862
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3007,6 +3007,12 @@
> [...]
>      name = "Cyryl Płotnicki";
>    };
> +  czapek1337 = {
> +    name = "czapek";
> +    email = "czapek1337@gmail.com";
> +    github = "czapek1337";
> +    githubId = 32851089;
> +  };

Needs to go in a dedicated commit, check the history of the `maintainer-list.nix` file.
