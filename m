From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dm-sans: init at 1.002
Date: Fri, 07 Oct 2022 10:27:38 +0000
Message-ID: <194771.rc989939442@nixpkgs.nixlore.dev>
In-Reply-To: <194771.patch.6054e49c0228@nixpkgs.nixlore.dev>
References: <194771@nixpkgs.nixlore.dev> <194771.patch.6054e49c0228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194771#discussion_r989939442
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dm-sans/default.nix b/pkgs/data/fonts/dm-sans/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    description =
> +      "A geometric sans-serif typeface";
> +    homepage =
> +      "https://github.com/googlefonts/dm-fonts";
> +    license = lib.licenses.ofl;
> +    maintainers = with lib.maintainers; [ gilice ];
> +  };
> +}

```suggestion
}

```
