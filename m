From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: 2022-12-01 -> 2023-02-01
Date: Sat, 04 Feb 2023 00:04:14 +0000
Message-ID: <214404.r1283918334@nixpkgs.nixlore.dev>
In-Reply-To: <214404@nixpkgs.nixlore.dev>
References: <214404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214404#pullrequestreview-1283918334
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests` (minus chromium) build happily, macos 10.15 & nixos x86_64. `pkgsStatic` & `pkgsCross.aarch64-multiplatform` variants build.

(cherry-picked to master for testing)
