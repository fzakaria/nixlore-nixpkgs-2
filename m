From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2mod_cli: init at 1.0.5
Date: Sun, 29 Nov 2020 23:41:05 +0000
Message-ID: <105391.rc532287320@nixpkgs.nixlore.dev>
In-Reply-To: <105391.patch.ba5e56f3e6bf@nixpkgs.nixlore.dev>
References: <105391@nixpkgs.nixlore.dev> <105391.patch.ba5e56f3e6bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105391#discussion_r532287320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2mod_cli/default.nix b/pkgs/games/r2mod_cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "A Risk of Rain 2 Mod Manager in Bash";
> +    homepage = "https://github.com/foldex/r2mod_cli";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.reedrw ];
> +    platforms = platforms.linux;
> +  };
> +
> +}

```suggestion
  };
}
```
