From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] python3Packages.pytest-shutil: Fixing build failures
Date: Fri, 17 Mar 2023 15:49:15 +0000
Message-ID: <221676.c1474042654@nixpkgs.nixlore.dev>
In-Reply-To: <221676@nixpkgs.nixlore.dev>
References: <221676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221676#issuecomment-1474042654
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 221676` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.qiskit-terra

  36 packages failed to build:

- noto-fonts-emoji
- nrfutil
- puddletag
- pynitrokey
- python310Packages.afdko
- python310Packages.dragonfly
- python310Packages.h3
- python310Packages.jarowinkler
- python310Packages.kaldi-active-grammar
- python310Packages.levenshtein
- python310Packages.line_profiler
- python310Packages.nototools
- python310Packages.pc-ble-driver-py
- python310Packages.phik
- python310Packages.rapidfuzz
- python310Packages.scikit-build
- python310Packages.segyio
- python310Packages.timezonefinder
- python310Packages.tweedledum
- python39Packages.afdko
- python39Packages.dragonfly
- python39Packages.h3
- python39Packages.jarowinkler
- python39Packages.kaldi-active-grammar
- python39Packages.levenshtein
- python39Packages.line_profiler
- python39Packages.nototools
- python39Packages.pc-ble-driver-py
- python39Packages.phik
- python39Packages.rapidfuzz
- python39Packages.scikit-build
- python39Packages.segyio
- python39Packages.timezonefinder
- python39Packages.tweedledum
- spotdl
- twitter-color-emoji

  23 packages built:

- blocksat-cli (python310Packages.blocksat-cli)
- buildbot (python310Packages.buildbot)
- buildbot-full (python310Packages.buildbot-full)
- buildbot-ui (python310Packages.buildbot-ui)
- buildbot-worker (python310Packages.buildbot-worker)
- python310Packages.pytest-server-fixtures
- python310Packages.pytest-shutil
- python310Packages.pytest-virtualenv
- python310Packages.ramlfications
- python310Packages.setuptoolsTrial
- python310Packages.zfec
- python39Packages.blocksat-cli
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.buildbot-worker
- python39Packages.pytest-server-fixtures
- python39Packages.pytest-shutil
- python39Packages.pytest-virtualenv
- python39Packages.ramlfications
- python39Packages.setuptoolsTrial
- python39Packages.zfec
- tahoe-lafs
