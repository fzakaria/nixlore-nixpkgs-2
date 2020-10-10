From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: create options for smaller derivation
Date: Sat, 10 Oct 2020 14:25:57 +0000
Message-ID: <98998.c706557471@nixpkgs.nixlore.dev>
In-Reply-To: <98998@nixpkgs.nixlore.dev>
References: <98998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98998#issuecomment-706557471
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah good with the `udev = systemd; # TODO: change to systemdMinimal` this really is quite minimal. I'll just merge then.

In any event, I'm always for exposing more flags on the nix expr level. It gives gentoo people less reason to complain about us :D.
