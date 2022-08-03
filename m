From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raft-canonical: ignore broken test
Date: Wed, 03 Aug 2022 10:41:54 +0000
Message-ID: <184524.c1203780543@nixpkgs.nixlore.dev>
In-Reply-To: <184524@nixpkgs.nixlore.dev>
References: <184524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184524#issuecomment-1203780543
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see libuv-1.44.2 (which causes the test to fail) in 22.05 and `nix build github:NixOS/nixpkgs/nixos-22.05#raft-canonical` doesn't fail. What is broken in 22.05?
