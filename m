From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Fri, 21 Apr 2023 07:36:57 +0000
Message-ID: <226008.rc1173421640@nixpkgs.nixlore.dev>
In-Reply-To: <226008.patch.feb891893453@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.patch.feb891893453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1173421640
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      - Scripting interface to be able to expand the scope of the software
> +      - Best of all, it's free and open source. Don't like something about it? Change
> +        it!
> +    '';
> +  };
> +
> +}
> +

Nitpick: there is an extra newline at the end of the file
