From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix SUNDIALS for macOS M1
Date: Sun, 10 Apr 2022 06:38:16 +0000
Message-ID: <166093.c1094195047@nixpkgs.nixlore.dev>
In-Reply-To: <166093@nixpkgs.nixlore.dev>
References: <166093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166093#issuecomment-1094195047
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 166093` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- librsb
- octave-jit

  1 package failed to build:

- octaveFull

  6 packages built:

- gama
- minc_widgets
- octave
- python310Packages.scikits-odes
- python39Packages.scikits-odes
- sundials
