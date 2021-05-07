From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base16-universal-manager: init at 1.0
Date: Fri, 07 May 2021 14:24:58 +0000
Message-ID: <121995.r654503457@nixpkgs.nixlore.dev>
In-Reply-To: <121995@nixpkgs.nixlore.dev>
References: <121995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121995#pullrequestreview-654503457
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected **NA**
- [x] patches that are remotely available are fetched with `fetchpatch` **NA**

##### Possible improvements
- please see review comments
- according to the CI there are tabs in your file.  i suggest running [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt) if you to automate out these concerns.

##### Comments
