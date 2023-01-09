From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sfepy: 2022.1 -> 2022.3
Date: Mon, 09 Jan 2023 20:54:49 +0000
Message-ID: <203386.rc1065099076@nixpkgs.nixlore.dev>
In-Reply-To: <203386.rc1065075885@nixpkgs.nixlore.dev>
References: <203386@nixpkgs.nixlore.dev> <203386.rc1065075885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203386#discussion_r1065099076
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scooby/default.nix b/pkgs/development/python-modules/scooby/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/banesullivan/scooby";
> +    description = "A Great Dane turned Python environment detective";

Done.
