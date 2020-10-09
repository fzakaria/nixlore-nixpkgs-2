From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.2.1
Date: Fri, 09 Oct 2020 04:39:02 +0000
Message-ID: <99964.rc502185153@nixpkgs.nixlore.dev>
In-Reply-To: <99964.patch.6a4c1972a222@nixpkgs.nixlore.dev>
References: <99964@nixpkgs.nixlore.dev> <99964.patch.6a4c1972a222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99964#discussion_r502185153
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "horizon-eda";
> +    repo = "horizon";
> +    rev = "v${version}";
> +    sha256 = "0b1bi99xdhbkb2vdb9y6kyqm0h8y0q168jf2xi8kd0z7kww8li2p";
> +  };
> +
> +  buildInputs = [
> +    boost

```suggestion
```
