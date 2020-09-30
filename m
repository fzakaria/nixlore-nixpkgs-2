From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottom: init at 0.4.7
Date: Wed, 30 Sep 2020 16:52:51 +0000
Message-ID: <99126.rc497659519@nixpkgs.nixlore.dev>
In-Reply-To: <99126.rc497243425@nixpkgs.nixlore.dev>
References: <99126@nixpkgs.nixlore.dev> <99126.rc497243425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99126#discussion_r497659519
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "ClementTsang";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "rDcJ5XF7L13MKZ8/J4sYD+UqC+HkZvxRtDkY9IVLH50=";
> +  };
> +
> +  cargoSha256 = "XeX6QM0a628mcaptNZkKAvDnGfW5tx+aWNBpMyjz44M=";
> +

Thanks, fixed!
