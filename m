From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.26 -> 1.5.27
Date: Sat, 03 Sep 2022 13:35:02 +0000
Message-ID: <187913.c1236121843@nixpkgs.nixlore.dev>
In-Reply-To: <187913@nixpkgs.nixlore.dev>
References: <187913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187913#issuecomment-1236121843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that was broken by https://github.com/NixOS/nixpkgs/pull/177318. Will probably need something like https://github.com/NixOS/nixpkgs/blob/53fcdfe1864c456d140992ee8e0ee84f8123da3f/nixos/tests/installed-tests/geocode-glib.nix#L5-L10
