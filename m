From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgreen: init at 1.4.0
Date: Thu, 27 May 2021 02:35:56 +0000
Message-ID: <124426.rc640246787@nixpkgs.nixlore.dev>
In-Reply-To: <124426.patch.a1ddc216083a@nixpkgs.nixlore.dev>
References: <124426@nixpkgs.nixlore.dev> <124426.patch.a1ddc216083a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124426#discussion_r640246787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7143,6 +7143,12 @@
>      githubId = 17120571;
>      name = "Xinhao Luo";
>    };
> +  nichtsfrei = {

Please put this into a separate commit with the message ``maintainers: add nichtsfrei`` and sort it alphabetically.
