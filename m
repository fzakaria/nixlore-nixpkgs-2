From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Mon, 03 May 2021 19:02:09 +0000
Message-ID: <121606.c831466336@nixpkgs.nixlore.dev>
In-Reply-To: <121606@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#issuecomment-831466336
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121606` at 94f29042 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python38Packages.qiskit <https://gist.github.com/b73bef0030fc3702ebe56678181ec483>
- python38Packages.qiskit-aer <https://gist.github.com/09143d781cfbcb447d49d6a5cf7a0b4c>
- python38Packages.qiskit-aqua <https://gist.github.com/a7cedd46065c59710c6eb5b8b4376111>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/b34bf5d8ed3eded0641a78c106d84a84>
- python38Packages.qiskit-ignis <https://gist.github.com/e43e362e0042a129c066cf84a2ae0167>
- python38Packages.qiskit-terra <https://gist.github.com/c2e173d43ced4f6954811004f6b5b842>
- python39Packages.qiskit <https://gist.github.com/7aad6ea1790205c5ab20daf22e9f7c31>
- python39Packages.qiskit-aer <https://gist.github.com/7faa52168a86e203b497295c07666c51>
- python39Packages.qiskit-aqua <https://gist.github.com/7157a7785feb00b220cec0f680eba8e5>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/3ff07aa1b69270afc62cf13d3d4ebfdd>
- python39Packages.qiskit-ignis <https://gist.github.com/63f550df710ea24fbed6e75de9b18459>
- python39Packages.qiskit-terra <https://gist.github.com/5b5e030eac15cccd5b71c0bb8eaaad12>

  2 packages built successfully:

- python38Packages.yfinance
- python39Packages.yfinance

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121606` at 9a36c867 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zile
