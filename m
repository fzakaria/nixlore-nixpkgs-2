From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.traits: 6.3.0 -> 6.3.2
Date: Mon, 15 Nov 2021 16:22:13 +0000
Message-ID: <146117.c969077895@nixpkgs.nixlore.dev>
In-Reply-To: <146117@nixpkgs.nixlore.dev>
References: <146117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146117#issuecomment-969077895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 146117` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.nipype
- python39Packages.nipype

  2 packages failed to build and already failed to build on hydra master:

- python38Packages.mayavi: log was empty
- python39Packages.mayavi: log was empty

8 packages built:

- python38Packages.apptools
- python38Packages.pyface
- python38Packages.traits
- python38Packages.traitsui
- python39Packages.apptools
- python39Packages.pyface
- python39Packages.traits
- python39Packages.traitsui
