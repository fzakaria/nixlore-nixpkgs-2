From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sphinx: 5.3.0 -> 6.1.3
Date: Thu, 12 Jan 2023 15:27:04 +0000
Message-ID: <210338.c1380563006@nixpkgs.nixlore.dev>
In-Reply-To: <210338@nixpkgs.nixlore.dev>
References: <210338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210338#issuecomment-1380563006
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann should we patch GHC with https://gitlab.haskell.org/ghc/ghc/-/commit/00dc51060881df81258ba3b3bdf447294618a4de?

Yes, can probably be applied before the sphinx update already on `haskell-updates`. Just a bit of an annoyance since it's a full rebuild.
