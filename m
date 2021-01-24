From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maturin: 0.8.3 -> 0.9.0
Date: Sun, 24 Jan 2021 23:57:03 +0000
Message-ID: <110095.c766463507@nixpkgs.nixlore.dev>
In-Reply-To: <110095@nixpkgs.nixlore.dev>
References: <110095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110095#issuecomment-766463507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110095` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.starlette

  8 packages failed to build and are new build failures:

- python38Packages.fastapi: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aer: log was empty
- python38Packages.qiskit-aqua: log was empty
- python38Packages.qiskit-ibmq-provider: log was empty
- python38Packages.qiskit-ignis: log was empty
- python38Packages.qiskit-terra: log https://termbin.com/f34z <https://termbin.com/f34z>
- python38Packages.starlette: log https://termbin.com/8f44 <https://termbin.com/8f44>

30 packages built:

- maturin
- python37Packages.fastapi
- python37Packages.fastdiff
- python37Packages.graphene
- python37Packages.johnnycanencrypt
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ibmq-provider
- python37Packages.qiskit-ignis
- python37Packages.qiskit-terra
- python37Packages.retworkx
- python37Packages.snapshottest
- python37Packages.starlette
- python37Packages.tumpa
- python37Packages.wasmer
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.johnnycanencrypt
- python38Packages.retworkx
- python38Packages.snapshottest
- python38Packages.tumpa
- python38Packages.wasmer
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.johnnycanencrypt
- python39Packages.retworkx
- python39Packages.snapshottest
- python39Packages.tumpa
- python39Packages.wasmer
