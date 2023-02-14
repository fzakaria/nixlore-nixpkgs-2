From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Tue, 14 Feb 2023 23:17:57 +0000
Message-ID: <215728.rc1106476756@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1106423101@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1106423101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1106476756
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  meta = {
> +    description = "Programming Library with Geometric Algorithms";
> +    longDescription = ''
> +      Geogram contains the main results in Geometry Processing from the former ALICE Inria project,
> +      that is, more than 30 research articles published in ACM SIGGRAPH, ACM Transactions on Graphics,
> +      Symposium on Geometry Processing and Eurographics.
> +      It was supported by two grants from the European Research Council (ERC): GOODSHAPE and VORPALINE.

Sure, I'll remove it. I simply copied the first paragraph from their README :slightly_smiling_face:
