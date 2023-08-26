From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Sat, 26 Aug 2023 22:48:16 +0000
Message-ID: <227900.c1694516353@nixpkgs.nixlore.dev>
In-Reply-To: <227900@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#issuecomment-1694516353
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***This should have gone to staging.***

This is not the appropriate behaviour here.

You can't just decide to flip up the game board when you're mad about how things are going in the game.

We have processes for development. Mass rebuilds ***cannot*** go in master. That's always been the case.

EDIT: note that [you'd acknowledged that fact already](https://github.com/NixOS/nixpkgs/pull/227900#issuecomment-1622319536).
