From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flottbot: init at 0.11.0
Date: Tue, 08 Aug 2023 14:03:12 +0000
Message-ID: <229444.rc1287174012@nixpkgs.nixlore.dev>
In-Reply-To: <229444.rc1285741567@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev> <229444.rc1285741567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444#discussion_r1287174012
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "538c2SkyOYmm84yM0svbPeJtSIMHRI6mot8MIP5wBfc=";
> +  };
> +
> +  vendorSha256 = "sha256-6j1nQBlFqd78v/CNV7ivwYZ5CEzGh+An6xcQr4dAkAs=";
> +
> +  subPackages = [ ];
> +
> +  doCheck = false; # Tries to do some networking :(

Sure
