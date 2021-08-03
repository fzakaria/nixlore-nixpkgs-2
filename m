From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recutils: replace name with pname&version
Date: Tue, 03 Aug 2021 14:29:08 +0000
Message-ID: <132401.c891894654@nixpkgs.nixlore.dev>
In-Reply-To: <132401@nixpkgs.nixlore.dev>
References: <132401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132401#issuecomment-891894654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 132401` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.nixos-functions.nixos-test

  2 packages failed to build and are new build failures:

- nixos-install-tools: log was empty
- selendroid: log was empty

13 packages built:

- buildah
- buildah-unwrapped
- chromedriver
- chromium
- exploitdb
- fast-cli
- freeciv
- freeciv_gtk
- freeciv_qt
- google-chrome
- puppeteer-cli
- recutils
- selenium-server-standalone
