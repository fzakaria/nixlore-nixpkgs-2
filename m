From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hidapi: fix build on darwin
Date: Sat, 08 May 2021 16:03:20 +0000
Message-ID: <122164.c835413071@nixpkgs.nixlore.dev>
In-Reply-To: <122164@nixpkgs.nixlore.dev>
References: <122164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122164#issuecomment-835413071
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122164` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- liquidctl
- plover.stable
- python38Packages.liquidctl
- python39Packages.liquidctl

  2 packages failed to build:

- python38Packages.ledgerwallet
- python39Packages.ledgerwallet

  27 packages built:

- cm-rgb
- electrum
- hwi (python38Packages.hwi)
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- onlykey-cli
- python38Packages.bitbox02
- python38Packages.btchip
- python38Packages.ckcc-protocol
- python38Packages.hidapi
- python38Packages.keepkey
- python38Packages.ledgerblue
- python38Packages.python-u2flib-host
- trezorctl (python38Packages.trezor)
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.bitbox02
- python39Packages.btchip
- python39Packages.ckcc-protocol
- python39Packages.hidapi
- python39Packages.hwi
- python39Packages.keepkey
- python39Packages.keepkey_agent
- python39Packages.ledger_agent
- python39Packages.ledgerblue
- python39Packages.python-u2flib-host
- python39Packages.trezor
- python39Packages.trezor_agent
