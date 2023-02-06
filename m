From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libredirect: fix build on musl libc
Date: Mon, 06 Feb 2023 22:37:32 +0000
Message-ID: <214854.r1286126544@nixpkgs.nixlore.dev>
In-Reply-To: <214854@nixpkgs.nixlore.dev>
References: <214854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214854#pullrequestreview-1286126544
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds on macos 10.15 and nixos x86_64 along with `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux`, `pkgsLLVM` variants. Builds for aarch64-linux (emulated).

(cherry-picked to master for testing)

Reviewed-by: risicle <risicle@users.noreply.github.com>
