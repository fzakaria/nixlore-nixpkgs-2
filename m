From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Wed, 10 Mar 2021 04:50:40 +0000
Message-ID: <115270.rc591035623@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc590723292@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc590723292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r591035623
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    homepage = "https://github.com/artoh/kitupiikki";
> +    description = "An accounting tool suitable for Finnish assocications and small business";
> +    maintainers = with maintainers; [ gspia ];
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +  };
> +}
> +

ok, removed now
