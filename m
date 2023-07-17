From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a Readme in `lib`
Date: Mon, 17 Jul 2023 21:54:13 +0000
Message-ID: <244044.rc1265940772@nixpkgs.nixlore.dev>
In-Reply-To: <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
References: <244044@nixpkgs.nixlore.dev> <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244044#discussion_r1265940772
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -0,0 +1,72 @@
> [...]
> +- [`options.nix`](options.nix): `lib.options` for anything relating to option definitions
> +- [`types.nix`](types.nix): `lib.types` for module system types
> +
> +## Reference documentation
> +
> +Reference documentation for library functions is written above each function as a multi-line comment.
> +These comments are processed using [nixdoc](https://github.com/nix-community/nixdoc) and [rendered in the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#chap-functions).
> +The comment format is described in the nixdoc README [here](https://github.com/nix-community/nixdoc#comment-format).

```suggestion
The nixdoc README describes the [comment format](https://github.com/nix-community/nixdoc#comment-format).
```
