From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh: Xonfig configuration commands error
Date: Tue, 24 Nov 2020 07:10:31 +0000
Message-ID: <104745.c732701423@nixpkgs.nixlore.dev>
In-Reply-To: <104745@nixpkgs.nixlore.dev>
References: <104745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104745#issuecomment-732701423
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this in a `nix-shell`, using `nixpkgs-unstable`, and the issue appears to be fixed.

However, on `nixos-unstable` I continue to see the same problem with `xonfig web`, but `xonfig wizard` seems to work.
