From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix editorconfig action
Date: Tue, 28 Feb 2023 19:11:17 +0000
Message-ID: <218853.rc1120646727@nixpkgs.nixlore.dev>
In-Reply-To: <218853.patch.8f8ccecd02dc@nixpkgs.nixlore.dev>
References: <218853@nixpkgs.nixlore.dev> <218853.patch.8f8ccecd02dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218853#discussion_r1120646727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-init/default.nix b/pkgs/tools/nix/nix-init/default.nix
> @@ -12,7 +12,7 @@
>  , callPackage
>  , spdx-license-list-data
>  }:
> -
> +

```suggestion

```

Probably a test to change if it reports errors? :D
