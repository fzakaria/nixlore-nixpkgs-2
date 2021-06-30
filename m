From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkra1n: init at 0.12.4
Date: Wed, 30 Jun 2021 22:47:59 +0000
Message-ID: <128798.rc661858973@nixpkgs.nixlore.dev>
In-Reply-To: <128798.patch.abf071d84191@nixpkgs.nixlore.dev>
References: <128798@nixpkgs.nixlore.dev> <128798.patch.abf071d84191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128798#discussion_r661858973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/checkra1n/default.nix b/pkgs/development/mobile/checkra1n/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    description = "Jailbreak for iPhone 5s though iPhone X, iOS 12.0 and up";
> +    homepage = "https://checkra.in/";
> +    license = licenses.unfreeRedistributable;
> +    maintainers = with maintainers; [ onny ];
> +    platforms = platforms.linux;
> +  };
> +}
> +

One final new line to much.
