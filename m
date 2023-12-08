From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-settings-components: init at 1.1.0
Date: Fri, 08 Dec 2023 18:55:02 +0000
Message-ID: <259238.r1772988971@nixpkgs.nixlore.dev>
In-Reply-To: <259238@nixpkgs.nixlore.dev>
References: <259238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259238#pullrequestreview-1772988971
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 259238` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lomiri.lomiri-settings-components

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_&4-linux
- [ ] executables tested on x86_&4-linux
  - libraries only, but ldd likes them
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
