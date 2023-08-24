From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nodePackages: drop broken ones
Date: Thu, 24 Aug 2023 00:35:57 +0000
Message-ID: <250592.r1592585766@nixpkgs.nixlore.dev>
In-Reply-To: <250592@nixpkgs.nixlore.dev>
References: <250592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250592#pullrequestreview-1592585766
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A lot of these have been broken for a while and no one has been able to fix them, so all of these removals seem reasonable to me

I'm merging this since `nodePackages` has an unfortunate tendency to accrue merge conflicts fast (gods I hate this package set...) and I don't see anything obviously problematic here

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
