From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Tue, 12 Sep 2023 14:46:49 +0000
Message-ID: <248184.rc1323160275@nixpkgs.nixlore.dev>
In-Reply-To: <248184.rc1323153808@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev> <248184.rc1323153808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#discussion_r1323160275
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -257,7 +257,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
>  # PHP interpreter, packages, extensions, tests and documentation
>  /doc/languages-frameworks/php.section.md          @aanderse @drupol @etu @globin @ma27 @talyz
>  /nixos/tests/php                                  @aanderse @drupol @etu @globin @ma27 @talyz
> -/pkgs/build-support/build-pecl.nix                @aanderse @drupol @etu @globin @ma27 @talyz
> +/pkgs/build-support/php                           @aanderse @drupol @etu @globin @ma27 @talyz

I'm waiting for feedback, but I believe they are busy... this is the reason why this PR took so long. As you said, maybe it's better to merge it and do modifications afterwards.
