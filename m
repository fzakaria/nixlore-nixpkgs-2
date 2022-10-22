From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faad2: 2.10.0 -> 2.10.1
Date: Sat, 22 Oct 2022 21:10:57 +0000
Message-ID: <197192.c1287920955@nixpkgs.nixlore.dev>
In-Reply-To: <197192@nixpkgs.nixlore.dev>
References: <197192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197192#issuecomment-1287920955
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds `gst_all_1.gst-plugins-bad`, `mpd` & `ocamlPackages.faad` on macos 10.15, nixos x86_64 & aarch64. `vlc` on nixos x86_64.

`pkgsStatic`, `pkgsMusl`, & `pkgsCross.aarch64-multiplatform` variants build.
