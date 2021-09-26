From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skawarePackages: Fall 2021 release
Date: Sun, 26 Sep 2021 16:25:15 +0000
Message-ID: <139544.c927332319@nixpkgs.nixlore.dev>
In-Reply-To: <139544@nixpkgs.nixlore.dev>
References: <139544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139544#issuecomment-927332319
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139544` at 50897969 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fdtools <https://gist.github.com/1f236585155a47b00090aec4c2cb9850>

  13 packages built successfully:

- execline (skawarePackages.execline)
- mdevd (skawarePackages.mdevd)
- nsss (skawarePackages.nsss)
- s6 (skawarePackages.s6)
- s6-dns (skawarePackages.s6-dns)
- s6-linux-init (skawarePackages.s6-linux-init)
- s6-linux-utils (skawarePackages.s6-linux-utils)
- s6-networking (skawarePackages.s6-networking)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- s6-rc (skawarePackages.s6-rc)
- sdnotify-wrapper (skawarePackages.sdnotify-wrapper)
- skalibs (skawarePackages.skalibs)
- utmps (skawarePackages.utmps)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139544` at 50897969 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fdtools <https://gist.github.com/9ece65ccc6392279d1dfd267dc229a63>

  13 packages built successfully:

- execline (skawarePackages.execline)
- mdevd (skawarePackages.mdevd)
- nsss (skawarePackages.nsss)
- s6 (skawarePackages.s6)
- s6-dns (skawarePackages.s6-dns)
- s6-linux-init (skawarePackages.s6-linux-init)
- s6-linux-utils (skawarePackages.s6-linux-utils)
- s6-networking (skawarePackages.s6-networking)
- s6-portable-utils (skawarePackages.s6-portable-utils)
- s6-rc (skawarePackages.s6-rc)
- sdnotify-wrapper (skawarePackages.sdnotify-wrapper)
- skalibs (skawarePackages.skalibs)
- utmps (skawarePackages.utmps)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
