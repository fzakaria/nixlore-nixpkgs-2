From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pydantic: 1.10.7 -> 1.10.8
Date: Sun, 28 May 2023 13:32:03 +0000
Message-ID: <234512.c1566142430@nixpkgs.nixlore.dev>
In-Reply-To: <234512@nixpkgs.nixlore.dev>
References: <234512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234512#issuecomment-1566142430
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it actually needs to be included in this derivation, but it seems to require support for the mkdocs `mike` plugin.
https://github.com/pydantic/pydantic/commit/40dafc43e936b1281f5ab45bfc8a548340027d2b
