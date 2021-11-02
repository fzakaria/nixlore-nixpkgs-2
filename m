From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiopg: 1.3.2 -> 1.3.3
Date: Tue, 02 Nov 2021 12:42:56 +0000
Message-ID: <144211.c957480500@nixpkgs.nixlore.dev>
In-Reply-To: <144211@nixpkgs.nixlore.dev>
References: <144211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144211#issuecomment-957480500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 144211` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build and already failed to build on hydra master:

- dyndnsc: log was empty
- esphome: log was empty
- platformio: log was empty
- python38Packages.cirq: log was empty
- python38Packages.cirq-rigetti: log was empty
- python38Packages.json-logging: log was empty
- python39Packages.cirq: log was empty
- python39Packages.cirq-rigetti: log was empty
- python39Packages.json-logging: log was empty
- theharvester: log was empty

29 packages built:

- home-assistant
- python38Packages.aiopg
- python38Packages.databases
- python38Packages.dependency-injector
- python38Packages.envoy-reader
- python38Packages.fastapi
- python38Packages.ha-philipsjs
- python38Packages.ismartgate
- python38Packages.orm
- python38Packages.pyquil
- python38Packages.respx
- python38Packages.slack-sdk
- python38Packages.slowapi
- python38Packages.starlette
- python39Packages.aiopg
- python39Packages.databases
- python39Packages.dependency-injector
- python39Packages.envoy-reader
- python39Packages.fastapi
- python39Packages.ha-philipsjs
- python39Packages.ismartgate
- python39Packages.orm
- python39Packages.pyquil
- python39Packages.respx
- python39Packages.slack-sdk
- python39Packages.slowapi
- python39Packages.starlette
- soco-cli
- wapiti
