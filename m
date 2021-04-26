From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-blackbox-tools: init at 2021-04-22
Date: Mon, 26 Apr 2021 00:58:13 +0000
Message-ID: <120573.rc619912332@nixpkgs.nixlore.dev>
In-Reply-To: <120573.patch.580e83525b71@nixpkgs.nixlore.dev>
References: <120573@nixpkgs.nixlore.dev> <120573.patch.580e83525b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120573#discussion_r619912332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/inav-blackbox-tools/default.nix b/pkgs/tools/misc/inav-blackbox-tools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    description = "Tools for working with blackbox flight logs";
> +    homepage = "https://github.com/inavflight/blackbox-tools";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ expipiplus1 ];
> +    platforms = platforms.all;
> +  };
> +}
> +

One final new line to much.
