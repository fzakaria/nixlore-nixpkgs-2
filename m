From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Mon, 14 Dec 2020 17:13:38 +0000
Message-ID: <104292.c744583167@nixpkgs.nixlore.dev>
In-Reply-To: <104292@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#issuecomment-744583167
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, do you know of an easy way to test this PR, ideally something directly nix-buildable like a NixOS test?

Hmm, no, sorry, my use case is external: https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/master/images/nixos

EDIT:
Oops, I think I misunderstood.
Yes, I think there's some vm test stuff already in nixpkgs, let me take a look
