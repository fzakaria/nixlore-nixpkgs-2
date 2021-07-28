From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: uniform extension naming convention
Date: Wed, 28 Jul 2021 12:29:34 +0000
Message-ID: <131589.rc678253698@nixpkgs.nixlore.dev>
In-Reply-To: <131589.patch.3ed37d70f57d@nixpkgs.nixlore.dev>
References: <131589@nixpkgs.nixlore.dev> <131589.patch.3ed37d70f57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131589#discussion_r678253698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -142,6 +142,11 @@ pt-services.clipcat.enable).
>  
>  - the `mingw-64` package has been upgraded from 6.0.0 to 9.0.0
>  
> +- The following Visual Studio Code extensions were renamed to keep the naming convention uniform.
> +  - `bbenoist.Nix` -> `bbenoist.nix`
> +  - `CoenraadS.bracket-pair-colorizer` -> `coenraads.bracket-pair-colorizer`
> +  - `golang.Go` -> `golang.go`

This is a useless release note. Just add aliases for them.
