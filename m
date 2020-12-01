From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: test & build shared library
Date: Tue, 01 Dec 2020 17:11:02 +0000
Message-ID: <97470.c736691379@nixpkgs.nixlore.dev>
In-Reply-To: <97470@nixpkgs.nixlore.dev>
References: <97470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97470#issuecomment-736691379
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 97470` [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python37Packages.qasm2image
- python38Packages.qasm2image
- python39Packages.qasm2image

  6 packages failed to build:

- gerbera
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ignis
- python39Packages.tiledb

  21 packages built:

- bear
- cloudcompare
- hal-hardware-analyzer
- lizardfs
- mtxclient
- nheko
- pdal
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ignis
- python37Packages.tiledb
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- python38Packages.tiledb
- spdlog (spdlog_1)
- spdlog_0
- tiledb
- waybar
