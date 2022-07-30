From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.4.0
Date: Sat, 30 Jul 2022 13:54:38 +0000
Message-ID: <181948.rc933809372@nixpkgs.nixlore.dev>
In-Reply-To: <181948.patch.23b79b96674a@nixpkgs.nixlore.dev>
References: <181948@nixpkgs.nixlore.dev> <181948.patch.23b79b96674a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181948#discussion_r933809372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +    longDescription = ''
> +      deal.II is a C++ program library targeted at the computational solution of
> +      partial differential equations using adaptive finite elements. It uses
> +      state-of-the-art programming techniques to offer you a modern interface to
> +      the complex data structures and algorithms required.
> +    '';
> +    homepage = "https://www.dealii.org/";
> +    downloadPage = "https://dealii.org/download.html";

Please point this to GitHub releases where we do wliaf the files from.
