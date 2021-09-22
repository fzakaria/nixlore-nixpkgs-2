From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Updated discord-ptb and discord-canary
Date: Wed, 22 Sep 2021 20:59:33 +0000
Message-ID: <139009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139009
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Doesn't start otherwise.

###### Things done
Removed note as `nix-shell maintainers/scripts/update.nix --argstr package discord --argstr commit true` can be used now.

* Built on platform(s)
  
  * [x]  x86_64-linux
* [x]  Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
* [x]  Tested execution of all binary files (usually in `./result/bin/`)
* [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139009
base-commit: 81a4a694d141094540b08664f8229279658c3a95
