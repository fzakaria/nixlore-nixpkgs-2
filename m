From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: init at 1.5.1
Date: Wed, 27 Oct 2021 19:03:27 +0000
Message-ID: <143160.rc737763607@nixpkgs.nixlore.dev>
In-Reply-To: <143160.rc737756136@nixpkgs.nixlore.dev>
References: <143160@nixpkgs.nixlore.dev> <143160.rc737756136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143160#discussion_r737763607
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      perlPackages.GlibObjectIntrospection
> +      perlPackages.Gtk3
> +      perlPackages.LocaleGettext
> +      perlPackages.PerlMagick
> +      perlPackages.TextCSV
> +      perlPackages.XMLParser
> +      perlPackages.XMLSimple
> +      perlPackages.XMLWriter

I'm not sure how to do that, sorry. Can you give a short example?
