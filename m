From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ark-pixel-font: init at 2023.08.15
Date: Wed, 06 Dec 2023 22:34:19 +0000
Message-ID: <250803.r1768747044@nixpkgs.nixlore.dev>
In-Reply-To: <250803@nixpkgs.nixlore.dev>
References: <250803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250803#pullrequestreview-1768747044
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 250803` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- ark-pixel-font
- python311Packages.bdffont
- python311Packages.bdffont.dist
- python311Packages.character-encoding-utils
- python311Packages.character-encoding-utils.dist
- python311Packages.pixel-font-builder
- python311Packages.pixel-font-builder.dist
- python311Packages.unidata-blocks
- python311Packages.unidata-blocks.dist

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
