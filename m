From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] libraw: add patch for CVE-2023-1729
Date: Sun, 20 Aug 2023 14:22:18 +0000
Message-ID: <250304.c1685297918@nixpkgs.nixlore.dev>
In-Reply-To: <250304@nixpkgs.nixlore.dev>
References: <250304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250304#issuecomment-1685297918
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to release-23.05 for review, built `passthru.tests` on nixos x86_64 & macos 10.15 with no new failures.

Built `pkgsStatic`, `pkgsCross.aarch64-multiplatform` variants, nixos x86_64.
