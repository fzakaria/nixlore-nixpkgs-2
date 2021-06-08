From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: pname="tor-browser" to make `nix run` work
Date: Tue, 08 Jun 2021 17:34:41 +0000
Message-ID: <126164.c856960535@nixpkgs.nixlore.dev>
In-Reply-To: <126164@nixpkgs.nixlore.dev>
References: <126164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126164#issuecomment-856960535
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy @SuperSandro2000 Sorry for spending your time. I didn't know about that before.

This Nix expression already have `meta.mainProgram` set to `tor-browser`.

It isn't in the Nixpkgs manual yet. It would be great if it does. but it would require another issue/PR.
