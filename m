From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Sat, 22 May 2021 15:06:51 +0000
Message-ID: <123323.rc637414570@nixpkgs.nixlore.dev>
In-Reply-To: <123323.rc637413032@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev> <123323.rc637413032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r637414570
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -71,12 +71,14 @@
> [...]
> -/pkgs/development/tools/poetry2nix @adisbladis
> +/maintainers/scripts/update-python-libraries	              @FRidh
> +/pkgs/top-level/python-packages.nix                         @FRidh @jonringer
> +/pkgs/development/interpreters/python                       @FRidh
> +/pkgs/development/python-modules                            @FRidh @jonringer
> +/doc/languages-frameworks/python.section.md                 @FRidh
> +/pkgs/development/tools/poetry2nix                          @adisbladis
> +/pkgs/development/interpreters/python/hooks                 @DavHau

done
