From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 22:38:41 +0000
Message-ID: <252012.rc1308025200@nixpkgs.nixlore.dev>
In-Reply-To: <252012.rc1307931017@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.rc1307931017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1308025200
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -7,6 +7,7 @@
>  , brotli, cairo, pixman, xorg, clisp, biber, woff2, xxHash

can confirm that it works now
