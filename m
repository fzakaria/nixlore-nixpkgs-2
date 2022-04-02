From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Sat, 02 Apr 2022 19:32:42 +0000
Message-ID: <166879.c1086708171@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1086708171
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was talking to @alyssais about this. She pointed out https://discourse.nixos.org/t/rfc-libtool-updates-and-improved-nix-nixos-support/15660 this to me too, which is very exciting.

I would like to move closer to `autoreconfPhase` by default, for all platforms.
