From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: enable hvf acceleration on aarch64-darwin
Date: Wed, 29 Sep 2021 21:34:14 +0000
Message-ID: <139960.c930562052@nixpkgs.nixlore.dev>
In-Reply-To: <139960@nixpkgs.nixlore.dev>
References: <139960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139960#issuecomment-930562052
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139960` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- alpine-make-vm-image

  9 packages built:

- cot (python39Packages.cot)
- kvm (qemu_kvm)
- lima
- out-of-tree
- podman
- python38Packages.cot
- qemu
- qemu-utils
- qemu_test
