From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Thu, 05 Aug 2021 18:23:44 +0000
Message-ID: <132617.rc683690111@nixpkgs.nixlore.dev>
In-Reply-To: <132617.rc683688882@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.rc683688882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r683690111
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mkshell.section.md b/doc/builders/special/mkshell.section.md
> @@ -15,3 +15,41 @@ pkgs.mkShell {
>    inputsFrom = with pkgs; [ hello gnutar ];
>  }
>  ```
> +# pkgs.mkShellMinimal {#sec-pkgs-mkShellMinimal}

I added it to the same file for now :shrug:
