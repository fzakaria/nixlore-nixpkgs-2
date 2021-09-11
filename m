From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages: add documentation
Date: Sat, 11 Sep 2021 15:55:33 +0000
Message-ID: <137243.rc706629010@nixpkgs.nixlore.dev>
In-Reply-To: <137243.patch.a75b1fa5a9df@nixpkgs.nixlore.dev>
References: <137243@nixpkgs.nixlore.dev> <137243.patch.a75b1fa5a9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137243#discussion_r706629010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/octave.section.md b/doc/languages-frameworks/octave.section.md
> @@ -0,0 +1,100 @@
> [...]
> +Octave is a modular scientific programming language and environment.
> +A majority of the packages supported by Octave from their [website](https://Octave.sourceforge.io/packages.php) are packaged in nixpkgs.
> +
> +## Structure {#ssec-octave-structure}
> +
> +All Octave add-on packages are available in two ways:
> +1. Under the top-level `Octave` attribute, `octave.pkgs`.
> +2. As a top-level attribute, `OctavePackages`.

octavePackages
