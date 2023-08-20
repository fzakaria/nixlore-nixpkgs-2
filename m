From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Sun, 20 Aug 2023 21:02:11 +0000
Message-ID: <250398.c1685396488@nixpkgs.nixlore.dev>
In-Reply-To: <250398@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#issuecomment-1685396488
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any suggestion about when or if this should target `staging` and how to validate if it's broken something unintentional? Pip being the bottom of ~all python packages means I can't really fully test this locally. (even though it "looks" innocuous). I'm unfamiliar with how PR's of this kind might need special handling.
