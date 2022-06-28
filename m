From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Tue, 28 Jun 2022 04:36:11 +0000
Message-ID: <179375.rc908021607@nixpkgs.nixlore.dev>
In-Reply-To: <179375.rc907825964@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev> <179375.rc907825964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#discussion_r908021607
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    requests
> +    click
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sephii/taxi/";
> +    description = "Taxi: timesheeting made easy";

Thanks :)
