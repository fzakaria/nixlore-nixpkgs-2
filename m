From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: build with cmake and fix license
Date: Sun, 07 Feb 2021 20:09:24 +0000
Message-ID: <112307.c774751984@nixpkgs.nixlore.dev>
In-Reply-To: <112307@nixpkgs.nixlore.dev>
References: <112307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112307#issuecomment-774751984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112307` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- crowbar
- eureka-editor
- giada
- octave-jit
- rtl_433
- welle-io

  1 package failed to build and already failed to build on hydra master:

- octaveFull: log was empty

  5 packages failed to build and are new build failures:

- fltk: log https://termbin.com/c4jd <https://termbin.com/c4jd>
- (fltk13): log was empty
- gama: log was empty
- minc_widgets: log was empty
- octave: log was empty

1 package built:

- fltk14
