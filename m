From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theharvester: 3.2.3 -> 4.0.0
Date: Wed, 07 Jul 2021 01:07:59 +0000
Message-ID: <129474.c875190539@nixpkgs.nixlore.dev>
In-Reply-To: <129474@nixpkgs.nixlore.dev>
References: <129474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129474#issuecomment-875190539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 129474` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- esphome: log was empty
- platformio: log was empty
- python38Packages.dependency-injector: log was empty
- python39Packages.dependency-injector: log was empty

12 packages built:

- dyndnsc
- python38Packages.fastapi
- python38Packages.graphene
- python38Packages.json-logging
- python38Packages.slowapi
- python38Packages.starlette
- python39Packages.fastapi
- python39Packages.graphene
- python39Packages.json-logging
- python39Packages.slowapi
- python39Packages.starlette
- theharvester
