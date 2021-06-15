From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Tue, 15 Jun 2021 14:44:09 +0000
Message-ID: <125427.rc651864141@nixpkgs.nixlore.dev>
In-Reply-To: <125427.rc651250512@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.rc651250512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r651864141
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/pastel.nix b/pkgs/development/ocaml-modules/reason-native/pastel.nix
> @@ -0,0 +1,19 @@
> [...]
> +  buildInputs = [
> +    reason
> +  ];
> +
> +  propagatedBuildInputs = [
> +    re
> +  ];
> +

Done
