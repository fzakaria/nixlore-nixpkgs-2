From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageMagick: 7.0.10 -> 7.0.11
Date: Mon, 02 Aug 2021 14:06:31 +0000
Message-ID: <132237.c891056680@nixpkgs.nixlore.dev>
In-Reply-To: <132237@nixpkgs.nixlore.dev>
References: <132237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132237#issuecomment-891056680
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails:
>
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-132237]$ nix log /nix/store/457nb1g077k4f7dksnm470v74zprkcgh-perl5.34.0-gscan2pdf-2.12.1.drv | ix
> http://ix.io/3uM1
> ```
weird

Result of `nixpkgs-review pr 132237` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- cd-hit
- docbook2odf
- gscan2pdf
- ikiwiki
- perl532Packages.Gtk3ImageView
- perl532Packages.LaTeXML
- perl532Packages.PerlMagick
- perl534Packages.Gtk3ImageView
- perl534Packages.LaTeXML
- perl534Packages.PerlMagick
- shutter
- timelapse-deflicker
