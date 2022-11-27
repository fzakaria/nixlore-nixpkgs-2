From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak selected packages
Date: Sun, 27 Nov 2022 20:48:17 +0000
Message-ID: <203327.c1328336626@nixpkgs.nixlore.dev>
In-Reply-To: <203327@nixpkgs.nixlore.dev>
References: <203327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203327#issuecomment-1328336626
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get quite a few build failures with this, e.g. bzlib

Likely prior failures, e.g. `bzlib` is already broken on `haskell-updates`.
