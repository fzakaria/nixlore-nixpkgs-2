From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] gitAndTools.gh: 1.1.0 -> 1.2.0
Date: Sat, 07 Nov 2020 15:57:55 +0000
Message-ID: <103079.c723462491@nixpkgs.nixlore.dev>
In-Reply-To: <103079@nixpkgs.nixlore.dev>
References: <103079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103079#issuecomment-723462491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/azyprs63dm8hs4r3hg9qmyidhhs79bg1-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
make: /bin/sh: No such file or directory
make: /bin/sh: No such file or directory
make: *** [Makefile:30: bin/gh] Error 127
```
