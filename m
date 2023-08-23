From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alacritty: init
Date: Wed, 23 Aug 2023 19:34:28 +0000
Message-ID: <194233.c1690528286@nixpkgs.nixlore.dev>
In-Reply-To: <194233@nixpkgs.nixlore.dev>
References: <194233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194233#issuecomment-1690528286
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that it looks more appropriate to Home Manager, since alacritty is a user program (I.E. needs no superuser privileges).

However, HM is not (yet) an official submodule of Nixpkgs monorepo.
