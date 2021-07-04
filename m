From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix enableParallelBuilding
Date: Sun, 04 Jul 2021 05:37:11 +0000
Message-ID: <129205.c873525848@nixpkgs.nixlore.dev>
In-Reply-To: <129205@nixpkgs.nixlore.dev>
References: <129205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129205#issuecomment-873525848
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129205` at 214ee12c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  810 packages skipped due to time constraints:

- _3mux
- act
- aerc
- age
- agebox
- air
- alertmanager-bot
- alertmanager-irc-relay
- amass
- amfora
- ...

  2 packages built successfully:

- boringssl
- nginxQuic

--------

Result of `nixpkgs-review pr 129205` at 214ee12c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gb-backup
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- python38Packages.tensorflowWithCuda
- python39Packages.tensorflowWithCuda
- secretscanner

  778 packages skipped due to time constraints:

- _3mux
- act
- aerc
- age
- agebox
- air
- alertmanager-bot
- alertmanager-irc-relay
- amass
- amfora
- ...

  2 packages built successfully:

- boringssl
- nginxQuic
