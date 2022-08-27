From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: 0.9.6 -> 0.10.0
Date: Sat, 27 Aug 2022 21:11:50 +0000
Message-ID: <188411.c1229267955@nixpkgs.nixlore.dev>
In-Reply-To: <188411@nixpkgs.nixlore.dev>
References: <188411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188411#issuecomment-1229267955
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to master for testing, builds `wireshark`, `sshping`, `ffmpeg` happily, macos 10.15 & nixos x86_64. Package builds, nixos aarch64. `pkgsMusl` `pkgsStatic` and `pkgsCross.aarch64-multiplatform variants build, nixos x86_64.
