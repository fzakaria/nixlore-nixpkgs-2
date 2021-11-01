From: "r3dl3g" <r3dl3g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eclipses.plugins: Add Apache ivyde, iyvderv, ivyant and ivy plugins
Date: Mon, 01 Nov 2021 20:55:39 +0000
Message-ID: <142407.rc740524405@nixpkgs.nixlore.dev>
In-Reply-To: <142407.rc740488399@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev> <142407.rc740488399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407#discussion_r740524405
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -639,4 +639,92 @@ rec {
> [...]
> +      homepage = "https://ant.apache.org/ivy/ivyde/index.html";
> +      description = "Ant Tasks integrated into Eclipse's Ant runtime";
> +      license = licenses.asl20;
> +      platforms = platforms.all;
> +    };
> +  };
> +
>  }

some add empty lines, some remove them... :-)
I'm fine to remove them.
