From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ksnip: init at 1.9.1
Date: Thu, 16 Sep 2021 22:54:42 +0000
Message-ID: <138064.rc710552636@nixpkgs.nixlore.dev>
In-Reply-To: <138064.rc710386791@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev> <138064.rc710386791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064#discussion_r710552636
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kColorPicker/default.nix b/pkgs/development/libraries/kColorPicker/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1167xwk75yiz697vddbz3lq42l7ckhyl2cvigy4m05qgg9693ksd";
> +  };
> +
> +  dontWrapQtApps = true;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    qtbase

Thanks :slightly_smiling_face:
