From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: 5.4.3 -> 5.4.4
Date: Tue, 11 Oct 2022 00:03:45 +0000
Message-ID: <195329.c1273926177@nixpkgs.nixlore.dev>
In-Reply-To: <195329@nixpkgs.nixlore.dev>
References: <195329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195329#issuecomment-1273926177
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reveals no new failures, macos 10.15 & nixos x86_64. `pkgsMusl`, `pkgsStatic` & `pkgsCross.aarch64-multiplatform` variants build. Builds, nixos aarch64.

But should be retargeted at master.
