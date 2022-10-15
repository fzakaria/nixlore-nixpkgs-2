From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.go: build fails
Date: Sat, 15 Oct 2022 10:09:23 +0000
Message-ID: <196111.c1279711846@nixpkgs.nixlore.dev>
In-Reply-To: <196111@nixpkgs.nixlore.dev>
References: <196111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196111#issuecomment-1279711846
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround I provide my own bootstrap binaries in my musl-nixos overlay: https://cyberchaos.dev/cyberchaoscreatures/musl-nixos/-/blob/aa87dc76996b4f9920ee2ce09a278fd62e4876d8/overlay.nix#L361
