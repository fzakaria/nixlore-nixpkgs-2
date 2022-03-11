From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguard-exporter: add service
Date: Fri, 11 Mar 2022 17:18:23 +0000
Message-ID: <163676.rc824918398@nixpkgs.nixlore.dev>
In-Reply-To: <163676.patch.d59f9399f18d@nixpkgs.nixlore.dev>
References: <163676@nixpkgs.nixlore.dev> <163676.patch.d59f9399f18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163676#discussion_r824918398
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5613,6 +5613,12 @@
> [...]
>      name = "Jeroen de Haas";
>    };
> +  jdheyburn = {
> +    email = "jdheyburn@gmail.com";
> +    github = "jdheyburn";
> +    githubId = 34041368;
> +    name = "Joe Heyburn";
> +  };

please turn this into a dedicated commit `maintainers: add jdheyburn`
