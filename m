From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wambo: init at 0.3.1
Date: Sat, 18 Feb 2023 02:50:04 +0000
Message-ID: <216862.rc1110528870@nixpkgs.nixlore.dev>
In-Reply-To: <216862.patch.cd413c3abe98@nixpkgs.nixlore.dev>
References: <216862@nixpkgs.nixlore.dev> <216862.patch.cd413c3abe98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216862#discussion_r1110528870
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wambo/default.nix b/pkgs/development/tools/wambo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    '';
> +    homepage = "https://github.com/phip1611/wambo";
> +    changelog = "https://github.com/phip1611/wambo/blob/v${version}/CHANGELOG.md";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ phip1611 ];
> +  };
> +}
> +

```suggestion
```
