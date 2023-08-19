From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-kde: init at unstable-2023-08-15
Date: Sat, 19 Aug 2023 17:49:34 +0000
Message-ID: <247601.rc1299234757@nixpkgs.nixlore.dev>
In-Reply-To: <247601.patch.db58732cbe66@nixpkgs.nixlore.dev>
References: <247601@nixpkgs.nixlore.dev> <247601.patch.db58732cbe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247601#discussion_r1299234757
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/whitesur-kde/default.nix b/pkgs/data/themes/whitesur-kde/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "A MacOS big sur like theme for KDE Plasma desktop";
> +    homepage = "https://github.com/vinceliuice/WhiteSur-kde";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.romildo ];
> +  };
> +}

```suggestion
})
```
