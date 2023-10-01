From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-23.05] ghostscript: 10.01.2 -> 10.02.0
Date: Sun, 01 Oct 2023 16:09:20 +0000
Message-ID: <257634.r1651928440@nixpkgs.nixlore.dev>
In-Reply-To: <257634@nixpkgs.nixlore.dev>
References: <257634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257634#pullrequestreview-1651928440
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.05 for testing, `passthru.tests` builds happily, macos 10.15 & nixos x86_64. Builds, aarch64-linux.

`pkgsCross.aarch64-multiplatform` & `pkgsi686Linux` variants build.

Reviewed-by: risicle <risicle@users.noreply.github.com>
