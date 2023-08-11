From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sparse: fix tests
Date: Fri, 11 Aug 2023 08:12:18 +0000
Message-ID: <248483.c1674365469@nixpkgs.nixlore.dev>
In-Reply-To: <248483@nixpkgs.nixlore.dev>
References: <248483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248483#issuecomment-1674365469
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248483` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-machine-learning.dist
- python310Packages.qiskit.dist

  4 packages failed to build:

- python310Packages.dask-glm
- python310Packages.dask-glm.dist
- python310Packages.dask-ml
- python310Packages.dask-ml.dist

  4 packages built:

- python310Packages.clifford
- python310Packages.clifford.dist
- python310Packages.sparse
- python310Packages.sparse.dist

`dask`issue looks unrelated.
