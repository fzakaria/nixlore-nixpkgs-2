From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llama-cpp-python
Date: Wed, 19 Jul 2023 16:14:35 +0000
Message-ID: <242792.c1642379588@nixpkgs.nixlore.dev>
In-Reply-To: <242792@nixpkgs.nixlore.dev>
References: <242792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242792#issuecomment-1642379588
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per comments in https://github.com/NixOS/nixpkgs/pull/225058 the pace of development of llama.cpp is incredible. Moreover the upstream provides well maintained `flake.nix` file, so it should be trivial to use that instead of nixpkgs.

I suggest to add a `flake.nix` file into the upstream llama-cpp-python repository.
