From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] kernel/linuxManualConfig: add variant metadata
Date: Mon, 02 Nov 2020 04:49:21 +0000
Message-ID: <102425.c720233827@nixpkgs.nixlore.dev>
In-Reply-To: <102425@nixpkgs.nixlore.dev>
References: <102425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102425#issuecomment-720233827
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-102425/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing to be built.
https://github.com/NixOS/nixpkgs/pull/102425
$ nix-shell /home/jon/.cache/nixpkgs-review/pr-102425/shell.nix
```
