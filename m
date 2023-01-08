From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Sun, 08 Jan 2023 18:54:52 +0000
Message-ID: <179752.rc1064187218@nixpkgs.nixlore.dev>
In-Reply-To: <179752.rc911444802@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.rc911444802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1064187218
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    # qtmqtt
> +    discount
> +  ];
> +
> +  meta = with lib; {
> +    description = "LabPlot is a FREE, open source and cross-platform Data Visualization and Analysis software accessible to everyone";
> +    homepage = "https://labplot.kde.org";
> +    license = []; # ?? is it multi licenced?

thanks
