From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.keras-tuner : init at 1.0.2
Date: Thu, 03 Jun 2021 04:47:59 +0000
Message-ID: <125202.rc644481086@nixpkgs.nixlore.dev>
In-Reply-To: <125202.rc643074455@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev> <125202.rc643074455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202#discussion_r644481086
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    requests
> +    tabulate
> +    terminaltables
> +    tensorflow_2
> +    tensorflow-tensorboard_2
> +  ];
> +  checkInputs = [
> +    pytest

Done
