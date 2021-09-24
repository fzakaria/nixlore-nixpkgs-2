From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceres-solver: 2.0.0 split outputs, build dynamic, default with blas
Date: Fri, 24 Sep 2021 04:41:17 +0000
Message-ID: <139268.c926336658@nixpkgs.nixlore.dev>
In-Reply-To: <139268@nixpkgs.nixlore.dev>
References: <139268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139268#issuecomment-926336658
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139268` at 8e127e05 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openmvs <https://gist.github.com/ea01f7756fd553e76513bf6ed7f0b26a>

  1 package skipped due to time constraints:

- colmapWithCuda

  2 packages built successfully:

- ceres-solver
- colmap

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
