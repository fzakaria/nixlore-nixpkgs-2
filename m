From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pragha: init at 1.3.4
Date: Thu, 18 Feb 2021 02:17:03 +0000
Message-ID: <113356.rc578079045@nixpkgs.nixlore.dev>
In-Reply-To: <113356.patch.c7b65c5205c9@nixpkgs.nixlore.dev>
References: <113356@nixpkgs.nixlore.dev> <113356.patch.c7b65c5205c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113356#discussion_r578079045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5866,6 +5866,12 @@
>      githubId = 22836301;
>      name = "Mateusz Mazur";
>    };
> +  mbaeten = {

Please put this into a separate commit with the message ``maintainers: add mbaeten `` and all the package related changes into a commit with the message ``pragha: init at 1.3.4``.
