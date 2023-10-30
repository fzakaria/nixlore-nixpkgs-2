From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quillcpp: init at 3.3.1
Date: Mon, 30 Oct 2023 21:14:04 +0000
Message-ID: <256454.rc1376809232@nixpkgs.nixlore.dev>
In-Reply-To: <256454.patch.a5cd3b366d73@nixpkgs.nixlore.dev>
References: <256454@nixpkgs.nixlore.dev> <256454.patch.a5cd3b366d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256454#discussion_r1376809232
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7608,6 +7608,13 @@
> [...]
>    };
> +  jacekpoz = {
> +    name = "Jacek Poziemski";
> +    email = "jacekpoz@cock.li";
> +    matrix = "@jacekpoz:jacekpoz.pl";
> +    github = "jacekpoz";
> +    githubId = 64381190;
> +  };

Changes to maintainer-list.nix are usually done in a separate commit.
