From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiowaveform: init at 1.4.2
Date: Wed, 25 Nov 2020 01:57:51 +0000
Message-ID: <101947.rc530058346@nixpkgs.nixlore.dev>
In-Reply-To: <101947.patch.4418d1189db7@nixpkgs.nixlore.dev>
References: <101947@nixpkgs.nixlore.dev> <101947.patch.4418d1189db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101947#discussion_r530058346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2407,6 +2407,12 @@
>      githubId = 984691;
>      name = "Evan Danaher";
>    };
> +  edbentley = {
> +    email = "hello@edbentley.dev";
> +    github = "edbentley";
> +    githubId = 15923595;
> +    name = "Ed Bentley";

Please put this into a separate commit with the message: ``maintainers: add edbentley``
