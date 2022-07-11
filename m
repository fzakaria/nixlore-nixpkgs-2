From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add mips64el bootstrap-files
Date: Mon, 11 Jul 2022 19:21:51 +0000
Message-ID: <180223.c1180776226@nixpkgs.nixlore.dev>
In-Reply-To: <180223@nixpkgs.nixlore.dev>
References: <180223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180223#issuecomment-1180776226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to go.  A few small fixes are needed for non-cross builds of the latest nix on mips, but they have nothing to do with the bootstrap-files.

@lovesegfault, please let us know when you have uploaded these files to `tarballs.nixos.org`.
