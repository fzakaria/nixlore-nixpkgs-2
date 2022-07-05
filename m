From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:21:14 +0000
Message-ID: <177530.rc913684166@nixpkgs.nixlore.dev>
In-Reply-To: <177530.patch.cbbc584a70a8@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.patch.cbbc584a70a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913684166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qmake2cmake/default.nix b/pkgs/development/python-modules/qmake2cmake/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  /*
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-5h5891RDGgisv5VJUBSepbZq/3c4CnsPdTk2iJ3rKmg=";
> +  };
> +  */
> +

```suggestion
```
