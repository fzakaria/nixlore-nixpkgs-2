From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: fix crossSystem localSystem comparison
Date: Sat, 17 Jun 2023 10:07:55 +0000
Message-ID: <237427.c1595699058@nixpkgs.nixlore.dev>
In-Reply-To: <237427@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427#issuecomment-1595699058
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which nix version, and which command is that?

Both `nix build` and `nixos-rebuild` produce the same message if invoked twice, the first time resulting in an error code and trace.

Nix version is `2.15.1`.
