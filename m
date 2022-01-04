From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: 6.1.0 -> 6.2.0
Date: Tue, 04 Jan 2022 17:45:11 +0000
Message-ID: <146526.c1005035864@nixpkgs.nixlore.dev>
In-Reply-To: <146526@nixpkgs.nixlore.dev>
References: <146526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146526#issuecomment-1005035864
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I don't think `meson_0_60` should have been added](https://github.com/NixOS/nixpkgs/pull/150486#issuecomment-1002093866), and I'd rather wait for https://github.com/NixOS/nixpkgs/pull/144779/ so fixing the mess of Meson versions we now have doesn't become even more complicated.
