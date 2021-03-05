From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 00:56:02 +0000
Message-ID: <115121.rc587945945@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r587945945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/xjadeo/default.nix b/pkgs/tools/video/xjadeo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    '';
> +    homepage = "http://xjadeo.sf.net";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ mitchmindtree ];
> +  };
> +}
> +

One final new line to much.
