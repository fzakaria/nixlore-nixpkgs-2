From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.seaborn: 0.11.1 -> 0.11.2
Date: Mon, 23 Aug 2021 11:51:48 +0000
Message-ID: <135275.c903694877@nixpkgs.nixlore.dev>
In-Reply-To: <135275@nixpkgs.nixlore.dev>
References: <135275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135275#issuecomment-903694877
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135275` at 14d21880 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- python38Packages.graspologic
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python39Packages.graspologic
- python39Packages.qiskit
- python39Packages.qiskit-aqua

  14 packages built successfully:

- python38Packages.hyppo
- python38Packages.pycm
- python38Packages.qiskit-aer
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.seaborn
- python39Packages.hyppo
- python39Packages.pycm
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.seaborn

--------

Result of `nixpkgs-review pr 135275` at 14d21880 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python38Packages.qiskit-aer <https://gist.github.com/26205354c55a32a83ae88c365ebdec9f>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/59c8c7ce82dd6b6f2231275c2b27e9a5>
- python38Packages.qiskit-ignis <https://gist.github.com/8e94bce6246534dbb353abea3de63d27>
- python38Packages.qiskit-terra <https://gist.github.com/59306d657202c1de858109356db427a8>
- python39Packages.qiskit-aer <https://gist.github.com/e0b7733029f3cac291ff6119a365442f>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/0710207b05bfc9203d719cc076335eb4>
- python39Packages.qiskit-ignis <https://gist.github.com/03b421054e80b02de7b9bcae44490c91>
- python39Packages.qiskit-terra <https://gist.github.com/46d1f54fd33bc3b0632301cc2d3c9863>

  6 packages skipped due to time constraints:

- python38Packages.graspologic
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python39Packages.graspologic
- python39Packages.qiskit
- python39Packages.qiskit-aqua

  6 packages built successfully:

- python38Packages.hyppo
- python38Packages.pycm
- python38Packages.seaborn
- python39Packages.hyppo
- python39Packages.pycm
- python39Packages.seaborn

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
