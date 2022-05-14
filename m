From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: move matrix services into their category
Date: Sat, 14 May 2022 07:51:20 +0000
Message-ID: <172819.c1126665562@nixpkgs.nixlore.dev>
In-Reply-To: <172819@nixpkgs.nixlore.dev>
References: <172819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172819#issuecomment-1126665562
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is redundant though is the new module file path: `./services/matrix/matrix-conduit.nix`. I think this could safely be shortened to `./services/matrix/conduit.nix` (same for the others)

That sounds good, I've updated the patch.
