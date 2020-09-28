From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Mon, 28 Sep 2020 20:54:29 +0000
Message-ID: <98767.rc496226278@nixpkgs.nixlore.dev>
In-Reply-To: <98767.rc495598222@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.rc495598222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r496226278
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-deviation/default.nix b/pkgs/development/python-modules/dbus-deviation/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "023lkfvbrz3zv68p0qy0xk6r46d7nf4wifwqwmm3gn07d283rfyg";
> +  };
> +
> +  propagatedBuildInputs = [
> +    lxml
> +  ];
> +
> +  buildInputs = [

Right.
