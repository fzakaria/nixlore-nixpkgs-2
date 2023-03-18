From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sat, 18 Mar 2023 01:37:11 +0000
Message-ID: <194942.rc1140890518@nixpkgs.nixlore.dev>
In-Reply-To: <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r1140890518
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    description = "The official balena Command Line Interface";
> +    longDescription = ''
> +      The balena CLI is a Command Line Interface for balenaCloud or openBalena. It is a software
> +      tool available for Windows, macOS and Linux, used through a command prompt / terminal window.
> +      It can be used interactively or invoked in scripts. The balena CLI builds on the balena API
> +      and the balena SDK, and can also be directly imported in Node.js applications.
> +    '';
> +

```suggestion
```
Removing empty line.
