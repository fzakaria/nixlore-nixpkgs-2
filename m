From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcs-api-client: 0.8.0 -> 0.14.0
Date: Thu, 28 Oct 2021 21:13:48 +0000
Message-ID: <143410.c954222516@nixpkgs.nixlore.dev>
In-Reply-To: <143410@nixpkgs.nixlore.dev>
References: <143410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143410#issuecomment-954222516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 143410` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python39Packages.cirq-rigetti: log was empty
- python39Packages.pyquil: log was empty

  2 packages failed to build and are new build failures:

- python38Packages.cirq-rigetti: log was empty
- python38Packages.pyquil: log was empty

2 packages built:

- python38Packages.qcs-api-client
- python39Packages.qcs-api-client
