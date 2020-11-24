From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.qiskit: 0.20.0 -> 0.23.1, update dependencies & subpackages
Date: Tue, 24 Nov 2020 02:04:40 +0000
Message-ID: <100007.c732538692@nixpkgs.nixlore.dev>
In-Reply-To: <100007@nixpkgs.nixlore.dev>
References: <100007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100007#issuecomment-732538692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 100007` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python37Packages.qasm2image
- python38Packages.qasm2image

  10 packages failed to build:

- home-assistant
- python27Packages.pylatexenc
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ignis
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis

  22 packages built:

- google-music-scripts
- python27Packages.docplex
- python37Packages.docplex
- python37Packages.fastjsonschema
- python37Packages.google-music
- python37Packages.httpcore
- python37Packages.httpx
- python37Packages.pproxy
- python37Packages.pylatexenc
- python37Packages.qiskit-ibmq-provider
- python37Packages.qiskit-terra
- python37Packages.retworkx
- python38Packages.docplex
- python38Packages.fastjsonschema
- python38Packages.google-music
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.pproxy
- python38Packages.pylatexenc
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-terra
- python38Packages.retworkx

The other failures are related to broken cmake on my system.
