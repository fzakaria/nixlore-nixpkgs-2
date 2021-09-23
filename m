From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gigalixir: init 1.2.3
Date: Thu, 23 Sep 2021 21:00:14 +0000
Message-ID: <139212.rc715151174@nixpkgs.nixlore.dev>
In-Reply-To: <139212.rc715085605@nixpkgs.nixlore.dev>
References: <139212@nixpkgs.nixlore.dev> <139212.rc715085605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139212#discussion_r715151174
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gigalixir/default.nix b/pkgs/development/python-modules/gigalixir/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    qrcode
> +    pyopenssl
> +  ];
> +
> +  checkInputs = [
> +    httpretty
> +    sure
> +    pytest-runner

Done
