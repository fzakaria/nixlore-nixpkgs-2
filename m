From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added Kodi elementum plugin(binary)
Date: Mon, 11 Oct 2021 12:51:24 +0000
Message-ID: <140386.rc726089272@nixpkgs.nixlore.dev>
In-Reply-To: <140386.patch.726fd18cc88f@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev> <140386.patch.726fd18cc88f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386#discussion_r726089272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12638,5 +12638,11 @@
> [...]
> +    name = "AlmostNobody";
> +    email = "almost0nobody@gmail.com";
> +    github = "almostnobody";
> +    githubId = 1583339;
> +  };
>  
> -}
> +  }

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
