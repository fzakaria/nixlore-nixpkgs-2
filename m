From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hidapi: 0.10.1 -> 0.11.0.post2
Date: Tue, 16 Nov 2021 13:00:33 +0000
Message-ID: <142073.c970249864@nixpkgs.nixlore.dev>
In-Reply-To: <142073@nixpkgs.nixlore.dev>
References: <142073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142073#issuecomment-970249864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 142073` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- plover.stable

  2 packages failed to build and already failed to build on hydra master:

- python38Packages.ledgerwallet: log was empty
- python39Packages.ledgerwallet: log was empty

32 packages built:

- cm-rgb
- electron-cash
- electrum
- electrum-ltc
- hwi (python39Packages.hwi)
- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- liquidctl (python39Packages.liquidctl)
- onlykey-agent
- onlykey-cli
- python38Packages.bitbox02
- python38Packages.btchip
- python38Packages.ckcc-protocol
- python38Packages.hidapi
- python38Packages.hwi
- python38Packages.keepkey
- python38Packages.keepkey_agent
- python38Packages.ledger_agent
- python38Packages.ledgerblue
- python38Packages.liquidctl
- python38Packages.python-u2flib-host
- python38Packages.trezor
- python38Packages.trezor_agent
- python39Packages.bitbox02
- python39Packages.btchip
- python39Packages.ckcc-protocol
- python39Packages.hidapi
- python39Packages.keepkey
- python39Packages.ledgerblue
- python39Packages.python-u2flib-host
- trezorctl (python39Packages.trezor)
- trezor_agent (python39Packages.trezor_agent)
