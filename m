From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dav1d: 1.1.0 -> 1.2.0
Date: Thu, 18 May 2023 22:24:08 +0000
Message-ID: <232586.r1433532639@nixpkgs.nixlore.dev>
In-Reply-To: <232586@nixpkgs.nixlore.dev>
References: <232586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232586#pullrequestreview-1433532639
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to master for testing, built `ffmpeg` 4, 5, 6, `libheif`, `gdal` on macos 10.15 & nixos x86_64. Built `vlc` on nixos x86_64, along with `pkgsMusl`, `pkgsStatic`, `pkgsCross.aarch64-multiplatform` & `pkgsCross.riscv64` variants of `dav1d`. Built `dav1d`, aarch64-linux.

Reviewed-by: risicle <risicle@users.noreply.github.com>
