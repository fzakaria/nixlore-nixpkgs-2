From: "helium18" <helium18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oak: init at v0.2
Date: Wed, 08 Jun 2022 12:20:19 +0000
Message-ID: <176867.rc892288204@nixpkgs.nixlore.dev>
In-Reply-To: <176867.patch.74ffc379504d@nixpkgs.nixlore.dev>
References: <176867@nixpkgs.nixlore.dev> <176867.patch.74ffc379504d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176867#discussion_r892288204
X-GitHub-Login: helium18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/oak/default.nix b/pkgs/development/interpreters/oak/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with lib; {
> +    description = "Expressive, simple, dynamic programming language";
> +    homepage = "https://oaklang.org/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tejasag ];
> +  };
> +}
> +

```suggestion
```
Trailing newline
