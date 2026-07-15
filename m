From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should enable flakes automatically when /etc/nixos/flake.nix is found
Date: Wed, 15 Jul 2026 19:43:36 +0000
Message-ID: <181471.c4984625597@nixpkgs.nixlore.dev>
In-Reply-To: <181471@nixpkgs.nixlore.dev>
References: <181471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181471#issuecomment-4984625597
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched from `nh` to `nixos-rebuild-ng` today on my setup, and pretty sure that the existence of `/etc/nixos/flake.nix` is indeed enough for `nixos-rebuild` to use flakes.

Feel free to reopen if I've missed something.
