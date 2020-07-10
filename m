From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notifymuch: Init at 0.1
Date: Fri, 10 Jul 2020 13:49:28 +0000
Message-ID: <92797.c656686799@nixpkgs.nixlore.dev>
In-Reply-To: <92797@nixpkgs.nixlore.dev>
References: <92797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92797#issuecomment-656686799
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64
- [x] executables tested on x86_64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected
- [x] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

- set `meta.platforms`

##### Comments

last commit was 5 years ago but it works.

I ran it and I saw a notification with my unread messages.
