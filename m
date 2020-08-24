From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: fix dynamic library loading, wrap for cross-compilation
Date: Mon, 24 Aug 2020 09:43:40 +0000
Message-ID: <95692.c679025319@nixpkgs.nixlore.dev>
In-Reply-To: <95692@nixpkgs.nixlore.dev>
References: <95692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95692#issuecomment-679025319
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For cross a test could be added that uses a qemu emulator. See e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/cross/default.nix.
