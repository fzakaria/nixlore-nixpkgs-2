From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x-create-mouse-void: init at 0.1
Date: Fri, 08 Jul 2022 07:09:21 +0000
Message-ID: <180641.rc916525632@nixpkgs.nixlore.dev>
In-Reply-To: <180641.rc916510655@nixpkgs.nixlore.dev>
References: <180641@nixpkgs.nixlore.dev> <180641.rc916510655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180641#discussion_r916525632
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14589,4 +14589,10 @@
> [...]
>      githubId = 23001619;
>    };
> +  eigengrau = {
> +    email = "seb@schattenkopie.de";
> +    name = "Sebastian Reuße";
> +    github = "eigengrau";
> +    githubId = 4939947;
> +  };

Hi! Could you clarify? This change is in 9712edc984d, which is already separate from the one adding the package (4d84afde092).
