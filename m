From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.nxapi: init at 1.6.0
Date: Mon, 01 May 2023 06:29:30 +0000
Message-ID: <210982.c1529401349@nixpkgs.nixlore.dev>
In-Reply-To: <210982@nixpkgs.nixlore.dev>
References: <210982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210982#issuecomment-1529401349
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @somasis.
This `nxapi` seems to be able to introduce with `buildNpmPackage`.
As you know, `node2nix` is very hard to maintain, and we'd like to avoid using it as much as possible, so could you please rewrite it?
