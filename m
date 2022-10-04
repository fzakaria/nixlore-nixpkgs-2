From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.streetsidesoftware.code-spell-ch: 2.3.1 -> 2.10.1
Date: Tue, 04 Oct 2022 08:11:47 +0000
Message-ID: <193938.rc986560130@nixpkgs.nixlore.dev>
In-Reply-To: <193938.patch.3241ef22f987@nixpkgs.nixlore.dev>
References: <193938@nixpkgs.nixlore.dev> <193938.patch.3241ef22f987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193938#discussion_r986560130
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2374,8 +2374,8 @@ let
>          mktplcRef = {
>            name = "code-spell-checker";
>            publisher = "streetsidesoftware";
> -          version = "2.3.1";
> -          sha256 = "0pm9i3zw4aa4qrcqnzb9bz166rl7p6nwb81m9rqzisdc85mx4s3x";
> +          version = "2.10.1";
> +          sha256 = "FeYkSML6QYtuIHIbAovOqlPwkKfNkHr7IdMCWwkynQ0=";

https://nixos.wiki/wiki/Nix_Hash

```suggestion
          sha256 = "sha256-FeYkSML6QYtuIHIbAovOqlPwkKfNkHr7IdMCWwkynQ0=";
```
