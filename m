From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 10.12.0 -> 10.15.0
Date: Wed, 14 Jun 2023 22:06:17 +0000
Message-ID: <237817.c1592053035@nixpkgs.nixlore.dev>
In-Reply-To: <237817@nixpkgs.nixlore.dev>
References: <237817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237817#issuecomment-1592053035
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested a build with `ALLOW_UNFREE=1 nix build --impure github:meppu/nixpkgs/postman#postman` and it works great! `v10.15.0`! Thanks @meppu!
