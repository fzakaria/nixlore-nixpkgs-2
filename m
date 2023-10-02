From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 18:16:19 +0000
Message-ID: <258301.rc1343007695@nixpkgs.nixlore.dev>
In-Reply-To: <258301.rc1342901213@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.rc1342901213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1343007695
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    glib
> +    libpcap
> +    libpng
> +    libslirp
> +    libXext
> +    libxkbfile
> +    libXrandr
> +    nasm

sure, I'll remove it.
