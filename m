From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] lrzip: 0.641 -> 0.650
Date: Sat, 02 Apr 2022 16:53:58 +0000
Message-ID: <166939.r929586956@nixpkgs.nixlore.dev>
In-Reply-To: <166939@nixpkgs.nixlore.dev>
References: <166939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166939#pullrequestreview-929586956
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` reveals no new failures, macos 10.15 & nixos x86_64.

`pkgsMusl` variant builds, nixos x86_64. `pkgsStatic` and `pkgsCross.aarch64-multiplatform` variants already not working on this branch.

Reviewed-by: risicle <risicle@users.noreply.github.com>
