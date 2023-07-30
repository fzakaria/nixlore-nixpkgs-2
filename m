From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU Firefox Wayland [GFX1-]: No GPUs detected via PCI [GFX1-]: glxtest: process failed (received signal 11)
Date: Sun, 30 Jul 2023 19:28:11 +0000
Message-ID: <202454.c1657247636@nixpkgs.nixlore.dev>
In-Reply-To: <202454@nixpkgs.nixlore.dev>
References: <202454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202454#issuecomment-1657247636
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I ended up using your snippet to inject the library, hope they use that one in the next release, but I think nixos should include your snippet by default until the issue is fixed upstream.
