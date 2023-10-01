From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] cups: 2.4.6 -> 2.4.7
Date: Sun, 01 Oct 2023 17:07:29 +0000
Message-ID: <257637.r1651934977@nixpkgs.nixlore.dev>
In-Reply-To: <257637@nixpkgs.nixlore.dev>
References: <257637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257637#pullrequestreview-1651934977
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.05 for testing, successfully built passthru.tests from #235748, macos 10.15 & nixos x86_64.

`pkgsCross.aarch64-multiplatform` & `pkgsi686Linux` variants build happily.

Reviewed-by: risicle <risicle@users.noreply.github.com>
