From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spdlog: 1.7.0 -> 1.8.1 (fixes BEAR build)
Date: Thu, 19 Nov 2020 12:04:24 +0000
Message-ID: <104261.c730328698@nixpkgs.nixlore.dev>
In-Reply-To: <104261@nixpkgs.nixlore.dev>
References: <104261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104261#issuecomment-730328698
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104261` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python37Packages.qasm2image
- python38Packages.qasm2image

  2 packages failed to build:

- gerbera
- waybar

  14 packages built:

- bear
- hal-hardware-analyzer
- lizardfs
- mtxclient
- nheko
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ignis
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- spdlog (spdlog_1)
