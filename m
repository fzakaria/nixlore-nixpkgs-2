From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fritzconnection: 1.5.0 -> 1.6.0
Date: Wed, 04 Aug 2021 05:26:14 +0000
Message-ID: <132595.c892373823@nixpkgs.nixlore.dev>
In-Reply-To: <132595@nixpkgs.nixlore.dev>
References: <132595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132595#issuecomment-892373823
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks fritzconnection

```
$ nix run nixpkgs#hydra-check python39Packages.fritzconnection
Build Status for nixpkgs.python39Packages.fritzconnection.x86_64-linux on unstable
✔ python3.9-fritzconnection-1.5.0 from 2021-07-29 - https://hydra.nixos.org/build/149028698```
