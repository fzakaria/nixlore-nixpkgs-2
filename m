From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gretl: init at 2020b
Date: Sat, 28 Nov 2020 20:36:12 +0000
Message-ID: <90075.rc532103871@nixpkgs.nixlore.dev>
In-Reply-To: <90075.patch.5f10cd5e0b1a@nixpkgs.nixlore.dev>
References: <90075@nixpkgs.nixlore.dev> <90075.patch.5f10cd5e0b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90075#discussion_r532103871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gretl/default.nix b/pkgs/applications/science/math/gretl/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    '';
> +    homepage = "http://gretl.sourceforge.net";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ dmrauh ];
> +    platforms = with platforms; all;
> +  };
> +}
> +

```suggestion
}
```
