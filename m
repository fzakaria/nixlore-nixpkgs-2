From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sat, 06 Aug 2022 17:06:03 +0000
Message-ID: <185427.rc939551605@nixpkgs.nixlore.dev>
In-Reply-To: <185427.patch.5edc4b5e3adb@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.patch.5edc4b5e3adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939551605
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1257,6 +1257,12 @@
> [...]
>      name = "Aldwin Vlasblom";
>    };
> +  aveltras = {
> +    email = "romain.viallard@outlook.fr";
> +    github = "aveltras";
> +    githubId = 790607;
> +    name = "Romain Viallard";
> +  };

This should be a separate commit. Please consult [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes) and don't forget about commit messages.
