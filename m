From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pbkdf: init at 1.1.0
Date: Mon, 05 Apr 2021 17:07:31 +0000
Message-ID: <118590.rc607206548@nixpkgs.nixlore.dev>
In-Reply-To: <118590.rc607149434@nixpkgs.nixlore.dev>
References: <118590@nixpkgs.nixlore.dev> <118590.rc607149434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118590#discussion_r607206548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pbkdf/default.nix b/pkgs/development/ocaml-modules/pbkdf/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = {
> +    description = "Password based key derivation functions (PBKDF) from PKCS#5";
> +    maintainers = [ lib.maintainers.sternenseemann ];
> +    license = lib.licenses.bsd2;
> +    homepage = "https://github.com/abeaumont/ocaml-pbkdf";
> +  };
> +}
> +

Why though?
