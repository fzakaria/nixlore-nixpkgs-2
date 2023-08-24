From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc manuals: add reference to nixos-render-docs
Date: Thu, 24 Aug 2023 19:41:48 +0000
Message-ID: <251190.rc1304784821@nixpkgs.nixlore.dev>
In-Reply-To: <251190.patch.4c3def1ae833@nixpkgs.nixlore.dev>
References: <251190@nixpkgs.nixlore.dev> <251190.patch.4c3def1ae833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251190#discussion_r1304784821
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -3,6 +3,7 @@
>  This directory houses the sources files for the Nixpkgs manual.
>  
>  You can find the [rendered documentation for Nixpkgs `unstable` on nixos.org](https://nixos.org/manual/nixpkgs/unstable/).
> +The rendering tool is [nixos-render-docs](https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs), sometimes abbreviated `nrd`.

```suggestion
The rendering tool is [nixos-render-docs](../pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs), sometimes abbreviated `nrd`.
```
