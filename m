From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops doesn't build
Date: Thu, 04 Nov 2021 23:56:50 +0000
Message-ID: <138584.c961521803@nixpkgs.nixlore.dev>
In-Reply-To: <138584@nixpkgs.nixlore.dev>
References: <138584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138584#issuecomment-961521803
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JanCVanB The NixOps packages don't bundle their own Nix, so these Nix errors seem to pertain to the Nix you've installed.
Maybe the [Nix on macOS matrix room](https://matrix.to/#/#macos:nixos.org) can help?
