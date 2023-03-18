From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: only set packpath/rtp as needed
Date: Sat, 18 Mar 2023 23:46:22 +0000
Message-ID: <221852.c1475034259@nixpkgs.nixlore.dev>
In-Reply-To: <221852@nixpkgs.nixlore.dev>
References: <221852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221852#issuecomment-1475034259
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you have any issue with it or you are just annoyed to see a useless folder in packpath ? 

I would like to make it possible to disable as part of https://github.com/NixOS/nixpkgs/pull/205932 (for instance it will be useless in home-manager with https://github.com/nix-community/home-manager/pull/3717) so I will probably refactor that one way or another later.
