From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] natural-docs: init at 2.1.1
Date: Sun, 30 May 2021 01:58:44 +0000
Message-ID: <124880.rc642005819@nixpkgs.nixlore.dev>
In-Reply-To: <124880.patch.42aa9864063e@nixpkgs.nixlore.dev>
References: <124880@nixpkgs.nixlore.dev> <124880.patch.42aa9864063e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124880#discussion_r642005819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/natural-docs/default.nix b/pkgs/applications/misc/natural-docs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = ''
> +      Natural Docs is an open source documentation generator for multiple
> +      programming languages. You document your code in a natural syntax that
> +      reads like plain English. Natural Docs then scans your code and builds
> +      high-quality HTML documentation from it.
> +    '';
> +    homepage = "https://naturaldocs.org";
> +    license = licenses.agpl3;

agpl3Plus or agpl3Only?
