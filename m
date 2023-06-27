From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recyclarr: init at 5.1.0
Date: Tue, 27 Jun 2023 21:20:12 +0000
Message-ID: <240119.rc1244373726@nixpkgs.nixlore.dev>
In-Reply-To: <240119.patch.2868e85d93d6@nixpkgs.nixlore.dev>
References: <240119@nixpkgs.nixlore.dev> <240119.patch.2868e85d93d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240119#discussion_r1244373726
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7989,6 +7989,12 @@
> [...]
>      githubId = 4646725;
>    };
> +  josephst = {
> +    name = "Joseph Stahl";
> +    email = "hello@josephstahl.com";
> +    github = "josephst";
> +    githubId = 1269177;
> +  };

Please put this into it's own commit called: `maintainers: add josephst`
