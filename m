From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add 6 vscode extensions
Date: Sat, 22 Apr 2023 16:35:45 +0000
Message-ID: <227581.rc1174436243@nixpkgs.nixlore.dev>
In-Reply-To: <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev> <227581.patch.073696cdea3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581#discussion_r1174436243
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -653,6 +669,31 @@ let
> [...]
> +        mktplcRef = {
> +          name = "code-translate";
> +          publisher = "w88975";
> +          version = "1.0.20";
> +          sha256 = "sha256-blqLK7S+RmEoyr9zktS5/SNC0GeSXnNpbhltyajoAfw=";
> +        };
> +        meta = {
> +          description  = "A Visual Studio Code purely hover translation extension";

A Visual Studio Code extension ...
