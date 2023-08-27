From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnquery: init at 9.11.0
Date: Sun, 27 Aug 2023 04:29:33 +0000
Message-ID: <251554.c1694566937@nixpkgs.nixlore.dev>
In-Reply-To: <251554@nixpkgs.nixlore.dev>
References: <251554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251554#issuecomment-1694566937
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review seems to have failed at the hash. Maybe you could redo it?

```console
error: hash mismatch in fixed-output derivation '/nix/store/zxpky2jz73wckpzdna41yb4c41r7m541-source.drv':
         specified: sha256-vSckQ49Mskqdewi4GcTZGu6069HeTG+A84M2ccsqudg=
            got:    sha256-cOKZRcwlzznhn31Pz28YrisO12pb9c0ULjTL/mnwOdE=
error: 1 dependencies of derivation '/nix/store/x7m6mlvnadfg9x26rrqk5gr69lcnjy0r-cnquery-8.24.2-go-modules.drv' failed to build
```
