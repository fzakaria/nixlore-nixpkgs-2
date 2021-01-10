From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn-timer: init at unstable-2017-08-20
Date: Sun, 10 Jan 2021 21:31:10 +0000
Message-ID: <108953.rc554625659@nixpkgs.nixlore.dev>
In-Reply-To: <108953.rc554618426@nixpkgs.nixlore.dev>
References: <108953@nixpkgs.nixlore.dev> <108953.rc554618426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108953#discussion_r554625659
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/urn-timer/default.nix b/pkgs/tools/misc/urn-timer/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    xxd
> +    pkg-config
> +    imagemagick
> +    rsync

done
