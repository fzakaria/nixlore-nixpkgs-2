From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: init at unstable-2022-03-31
Date: Sat, 05 Mar 2022 21:39:20 +0000
Message-ID: <162082.c1059835019@nixpkgs.nixlore.dev>
In-Reply-To: <162082@nixpkgs.nixlore.dev>
References: <162082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162082#issuecomment-1059835019
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on `x86_64-linux`
- [X] executables tested on `x86_64-linux`
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [X] phases are respected
- [X] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

All the previous comments.

##### Comments
