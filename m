From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p7zip source is gone
Date: Fri, 17 Feb 2023 17:55:40 +0000
Message-ID: <216766.c1435037066@nixpkgs.nixlore.dev>
In-Reply-To: <216766@nixpkgs.nixlore.dev>
References: <216766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216766#issuecomment-1435037066
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current master, that is 2abea38e0824edd57a3dcfe02f84e09a3a3734c5 sets `rev` to `v17.04`. There is no such tag at https://github.com/jinfeihan57/p7zip/tags

https://github.com/NixOS/nixpkgs/blob/2abea38e0824edd57a3dcfe02f84e09a3a3734c5/pkgs/tools/archivers/p7zip/default.nix#L10
