From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: clarify license situation with worldline again
Date: Thu, 12 Oct 2023 19:36:13 +0000
Message-ID: <254823.c1760255383@nixpkgs.nixlore.dev>
In-Reply-To: <254823@nixpkgs.nixlore.dev>
References: <254823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254823#issuecomment-1760255383
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the change to `unfreeRedistributable` instead

Note @Ashvith10 that this means Hydra will still not build this package, but that's not really relevant to this PR (and is a much bigger question of whether Hydra should build redistributable packages that are unfree) 🤷🏻‍♀️
