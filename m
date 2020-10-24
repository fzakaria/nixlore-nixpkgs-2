From: "jumper149" <jumper149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] blugon: fix build on darwin
Date: Sat, 24 Oct 2020 11:56:10 +0000
Message-ID: <101523.c715904436@nixpkgs.nixlore.dev>
In-Reply-To: <101523@nixpkgs.nixlore.dev>
References: <101523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101523#issuecomment-715904436
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, author of blugon here,

blugon was never intended for MacOS, as I personally have no clue of it and also no way to test anything.

Aside from that, does this commit https://github.com/jumper149/blugon/commit/d262cd05fb5f0d51351861a7188da2500455b34c make blugon work on Darwin (not just build?).

I really have no idea of Darwins display server etc.

If so, then I would rather just make a new release for blugon, saving you this workaround.
