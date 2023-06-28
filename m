From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zenity (cross-compilation to aarch64-linux)
Date: Wed, 28 Jun 2023 15:40:01 +0000
Message-ID: <238440.c1611668980@nixpkgs.nixlore.dev>
In-Reply-To: <238440@nixpkgs.nixlore.dev>
References: <238440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238440#issuecomment-1611668980
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy even much simpler way to reproduce `nix-build -A pkgsCross.aarch64-multiplatform.gnome.zenity` (but it build alot in process before fail)
