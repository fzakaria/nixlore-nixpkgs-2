From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] sundials: fix download URL and hash
Date: Sun, 06 Jun 2021 00:44:56 +0000
Message-ID: <125877.c855317134@nixpkgs.nixlore.dev>
In-Reply-To: <125877@nixpkgs.nixlore.dev>
References: <125877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125877#issuecomment-855317134
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125877` at a0940c6e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  78 packages skipped due to time constraints:

- gama
- librsb
- minc_widgets
- octave
- octave-jit
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- ...

  3 packages built successfully:

- python38Packages.scikits-odes
- python39Packages.scikits-odes
- sundials

--------

Result of `nixpkgs-review pr 125877` at a0940c6e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- openems
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.python-csxcad
- python39Packages.python-openems

  6 packages skipped due to time constraints:

- gama
- librsb
- minc_widgets
- octave
- octave-jit
- octavePackages.audio

  3 packages built successfully:

- python38Packages.scikits-odes
- python39Packages.scikits-odes
- sundials
