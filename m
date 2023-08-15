From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 09:49:59 +0000
Message-ID: <249297.rc1294397685@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1294391936@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1294391936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294397685
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    homepage = "https://github.com/PaddlePaddle/PaddleOCR";
> +    license = licenses.asl20;
> +    description = "Multilingual OCR toolkits based on PaddlePaddle";
> +    longDescription = ''
> +      PaddleOCR aims to create multilingual, awesome, leading, and practical OCR
> +      tools that help users train better models and apply them into practice.
> +    '';
> +  };

happy to be added as a maintainer.
