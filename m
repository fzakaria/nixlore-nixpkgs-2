From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 12 Apr 2022 18:19:18 +0000
Message-ID: <161788.rc848740977@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.bcb4456920ea@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.bcb4456920ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r848740977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -31,6 +31,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The default GHC version has been updated from 8.10.7 to 9.0.2. `pkgs.haskellPackages` and `pkgs.ghc` will now use this version by default.
>  
> +- The gnome and plasma installation cds now use `pkgs.calamares` and `pkgs.calamares-nixos-extensions` to allow users to easily install and set up NixOS with a gui.



GNOME, Plasma, CDs GUI
