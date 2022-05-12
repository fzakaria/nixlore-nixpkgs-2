From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: init at 0.23.0
Date: Thu, 12 May 2022 08:41:32 +0000
Message-ID: <172545.rc871108471@nixpkgs.nixlore.dev>
In-Reply-To: <172545.rc870681892@nixpkgs.nixlore.dev>
References: <172545@nixpkgs.nixlore.dev> <172545.rc870681892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172545#discussion_r871108471
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://gitlab.mpcdf.mpg.de/mtr/ducc";
> +    description = "Efficient algorithms for Fast Fourier transforms and more";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ parras ];
> +  };
> +
> +}

done.
