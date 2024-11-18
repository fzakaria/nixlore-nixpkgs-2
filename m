From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3_regc: init at 3.10.11
Date: Mon, 18 Nov 2024 13:29:23 +0000
Message-ID: <239436.rc1846585935@nixpkgs.nixlore.dev>
In-Reply-To: <239436.patch.67a002915d04@nixpkgs.nixlore.dev>
References: <239436@nixpkgs.nixlore.dev> <239436.patch.67a002915d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239436#discussion_r1846585935
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/regcpython/3-10.nix b/pkgs/development/interpreters/python/regcpython/3-10.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "A register-based version of CPython";
> +    longDescription = ''
> +      - compile it as you would compile CPython,
> +      - install it like you would install CPython,
> +      - use it as you you would use CPython,
> +      - but RegCPython is faster.
> +    '';

```suggestion
```
