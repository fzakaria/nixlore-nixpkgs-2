From: "MichaelVoelkel" <MichaelVoelkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of macOS
Date: Sun, 23 Oct 2022 08:18:17 +0000
Message-ID: <116341.c1288048570@nixpkgs.nixlore.dev>
In-Reply-To: <116341@nixpkgs.nixlore.dev>
References: <116341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116341#issuecomment-1288048570
X-GitHub-Login: MichaelVoelkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from May, any updates? I tried to `nix-shell -p qt6.qtbase` and got that it is not supported for `darwin-aarch64`. With `export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`, I got that package `valgrind-3.19.0` is even broken. I stopped there. I would love to switch to Nix (would also love to shift our company into that direction) but this is prohibitive :/ Maybe some way to build it manually? (found almost nothing about this via Google)
