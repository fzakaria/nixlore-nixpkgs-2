From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiounittest: 1.3.1 -> 1.4.0
Date: Wed, 07 Jul 2021 08:28:26 +0000
Message-ID: <128947.c875402742@nixpkgs.nixlore.dev>
In-Reply-To: <128947@nixpkgs.nixlore.dev>
References: <128947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128947#issuecomment-875402742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 128947` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build and already failed to build on hydra master:

- dyndnsc: log was empty
- esphome: log was empty
- platformio: log was empty
- python38Packages.dependency-injector: log was empty
- python38Packages.fastapi: log was empty
- python38Packages.json-logging: log was empty
- python38Packages.slack-sdk: log was empty
- python38Packages.starlette: log was empty
- python39Packages.dependency-injector: log was empty
- python39Packages.fastapi: log was empty
- python39Packages.json-logging: log was empty
- python39Packages.slack-sdk: log was empty
- python39Packages.starlette: log was empty

  1 package failed to build and are new build failure:

- home-assistant: log was empty

33 packages built:

- chia
- opsdroid
- python38Packages.aiosqlite
- python38Packages.aiounittest
- python38Packages.airly
- python38Packages.bellows
- python38Packages.databases
- python38Packages.google-cloud-firestore
- python38Packages.orm
- python38Packages.yalexs
- python38Packages.zha-quirks
- python38Packages.zigpy
- python38Packages.zigpy-cc
- python38Packages.zigpy-deconz
- python38Packages.zigpy-xbee
- python38Packages.zigpy-zigate
- python38Packages.zigpy-znp
- python39Packages.aiosqlite
- python39Packages.aiounittest
- python39Packages.airly
- python39Packages.bellows
- python39Packages.databases
- python39Packages.google-cloud-firestore
- python39Packages.orm
- python39Packages.yalexs
- python39Packages.zha-quirks
- python39Packages.zigpy
- python39Packages.zigpy-cc
- python39Packages.zigpy-deconz
- python39Packages.zigpy-xbee
- python39Packages.zigpy-zigate
- python39Packages.zigpy-znp
- theharvester
