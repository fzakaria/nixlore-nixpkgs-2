From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman 3.0.0 - hash mismatch in fixed-output derivation
Date: Sun, 14 Feb 2021 22:07:01 +0000
Message-ID: <113148.c778849416@nixpkgs.nixlore.dev>
In-Reply-To: <113148@nixpkgs.nixlore.dev>
References: <113148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113148#issuecomment-778849416
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/commit/a62f04d38e17b27d0aff300104b1dfc08564fd98, it isn't in `nixos-unstable` yet.
