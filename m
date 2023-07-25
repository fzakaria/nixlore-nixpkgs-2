From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Tue, 25 Jul 2023 06:32:24 +0000
Message-ID: <240329.c1649204239@nixpkgs.nixlore.dev>
In-Reply-To: <240329@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#issuecomment-1649204239
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trailing whitespace? This was never an issue before.

Then you just didn't have any before ;)
CI still fails because of them: https://github.com/NixOS/nixpkgs/actions/runs/5648374159/job/15300460602?pr=240329

> pkgs/applications/video/animdl/default.nix:
>	32: Trailing whitespace
>
> 1 errors found
> Error: Process completed with exit code 123.
