From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: init at 1.1.1
Date: Fri, 12 Mar 2021 23:41:08 +0000
Message-ID: <116117.rc593509196@nixpkgs.nixlore.dev>
In-Reply-To: <116117.patch.2770611a24d7@nixpkgs.nixlore.dev>
References: <116117@nixpkgs.nixlore.dev> <116117.patch.2770611a24d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116117#discussion_r593509196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zxing-cpp/default.nix b/pkgs/development/libraries/zxing-cpp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      image processing library implemented in C++.
> +
> +      It was originally ported from the Java ZXing Library but has been
> +      developed further and now includes many improvements in terms of quality
> +      and performance. It can both read and write barcodes in a number of
> +      formats.
> +    '';
> +    # license = licenses.apache;

I think you forgot something here.
