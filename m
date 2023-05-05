From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg: 2.1.4 -> 2.1.5.1
Date: Fri, 05 May 2023 00:36:51 +0000
Message-ID: <229623.r1414073909@nixpkgs.nixlore.dev>
In-Reply-To: <229623@nixpkgs.nixlore.dev>
References: <229623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229623#pullrequestreview-1414073909
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`passthru.tests` build, macos 10.15 & nixos x86_64. `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform` & `pkgsCross.riscv64` variants build. Builds on aarch64-linux.

(cherry-picked to master for testing)

Reviewed-by: risicle <risicle@users.noreply.github.com>
