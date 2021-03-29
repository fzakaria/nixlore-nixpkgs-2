From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytenable: init at 1.2.8
Date: Mon, 29 Mar 2021 20:01:08 +0000
Message-ID: <117898.rc603575387@nixpkgs.nixlore.dev>
In-Reply-To: <117898.rc602933069@nixpkgs.nixlore.dev>
References: <117898@nixpkgs.nixlore.dev> <117898.rc602933069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117898#discussion_r603575387
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = version;
> +    sha256 = "0fhmkjdcacpwyg7fajqfvnv3n9xd9rxjdpvi8z3j73a1gls36gf4";
> +  };
> +
> +  propagatedBuildInputs = [
> +    msgpack
> +    pyyaml
> +    ruamel_yaml

Looks like that I have to wait till it shows up.
