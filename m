From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars-wasm: init at 0.20.8
Date: Fri, 07 Jul 2023 02:09:41 +0000
Message-ID: <241981.rc1255134777@nixpkgs.nixlore.dev>
In-Reply-To: <241981.r1517632505@nixpkgs.nixlore.dev>
References: <241981@nixpkgs.nixlore.dev> <241981.r1517632505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241981#discussion_r1255134777
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar-wasm.nix b/pkgs/development/tools/parsing/tree-sitter/grammar-wasm.nix
> @@ -0,0 +1,46 @@
> +{ stdenv
> +, nodejs
> +, tree-sitter
> +, lib
> +, emscripten
> +}:
> +

```suggestion
```
