From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] init at 2.0.0 Fuchsia Pop
Date: Mon, 13 Mar 2023 18:38:31 +0000
Message-ID: <221034.rc1134471550@nixpkgs.nixlore.dev>
In-Reply-To: <221034.r1337726209@nixpkgs.nixlore.dev>
References: <221034@nixpkgs.nixlore.dev> <221034.r1337726209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221034#discussion_r1134471550
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cursor/fuchsia-pop/default.nix b/pkgs/desktops/cursor/fuchsia-pop/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    description = "Fuchsia cursor Theme";
> +    homepage = "https://github.com/ful1e5/fuchsia-cursor";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;
> +    maintainers = [ mataintainers.mrtuxa ];
> +  };
> +}

```suggestion
}

```
No newline at end of file
