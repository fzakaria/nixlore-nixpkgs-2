From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Sat, 07 Feb 2026 22:38:04 +0000
Message-ID: <225496.c3865673616@nixpkgs.nixlore.dev>
In-Reply-To: <225496@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#issuecomment-3865673616
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only learned that there was a `toLua` in nixpkgs today, but I wrote my own sometime in early 2023 as well! It looks like we came up with almost the same idea at almost the same time: here's my [initial version](https://github.com/anna328p/configuration.nix/blob/a9d9c84ee69a3a2d9b5df2e68bd9a89f772d1db4/lib/lua.nix#L213-L237) and [current version](https://github.com/anna328p/nix-prelude/blob/1a50837b6e47b497d41fe503c3bc72c01e138b92/lua.nix) of `toLua`.

This isn't really feedback on the issue, I just thought it was neat.
