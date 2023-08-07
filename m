From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ucblogo: init at 6.2.2
Date: Mon, 07 Aug 2023 21:27:14 +0000
Message-ID: <204748.rc1286397967@nixpkgs.nixlore.dev>
In-Reply-To: <204748.patch.1ca11a949da5@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev> <204748.patch.1ca11a949da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748#discussion_r1286397967
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16024,4 +16024,10 @@
> [...]
>      githubId = 45833444;
>    };
> +  hllizi = {
> +    name = "David Lahm";
> +    email = "david@klinger-lahm.de";
> +    github = "hllizi";
> +    githubId = 35627697;
> +  };

Please move this into a separate commit titled `maintainers: add hllizi`
