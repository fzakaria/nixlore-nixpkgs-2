From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx-fortran: init at unstable-2022-03-02
Date: Sun, 07 Aug 2022 20:03:09 +0000
Message-ID: <181271.rc939716055@nixpkgs.nixlore.dev>
In-Reply-To: <181271.patch.10484091c916@nixpkgs.nixlore.dev>
References: <181271@nixpkgs.nixlore.dev> <181271.patch.10484091c916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181271#discussion_r939716055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-fortran/default.nix b/pkgs/development/python-modules/sphinx-fortran/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "VACUMM";
> +    repo = pname;
> +    rev = "394ae990b43ed43fcff8beb048632f5e99794264";
> +    sha256 = "sha256-IVKu5u9gqs7/9EZrf4ZYd12K6J31u+/B8kk4+8yfohM=";
> +  };
> +
> +

```suggestion

```
