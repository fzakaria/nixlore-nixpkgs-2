From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcs-api-client: 0.14.0 -> 0.15.0
Date: Fri, 05 Nov 2021 10:16:23 +0000
Message-ID: <144719.c961774737@nixpkgs.nixlore.dev>
In-Reply-To: <144719@nixpkgs.nixlore.dev>
References: <144719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144719#issuecomment-961774737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 144719` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- python38Packages.cirq: log was empty
- python38Packages.cirq-rigetti: log was empty
- python39Packages.cirq: log was empty
- python39Packages.cirq-rigetti: log was empty

4 packages built:

- python38Packages.pyquil
- python38Packages.qcs-api-client
- python39Packages.pyquil
- python39Packages.qcs-api-client
