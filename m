From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 23.05] libvpx: 1.13.0 -> 1.13.1
Date: Sun, 01 Oct 2023 17:48:58 +0000
Message-ID: <258350.c1742151543@nixpkgs.nixlore.dev>
In-Reply-To: <258350@nixpkgs.nixlore.dev>
References: <258350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258350#issuecomment-1742151543
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to `release-23.05` for testing, `ffmpeg` 4, 5, 6 & `gst_all_1.gst-plugins-good` build happily, nixos x86_64 & macos 10.15.

`pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform` & `pkgsi686Linux` variants build happily.
