From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Update Haskell package set to Stackage Nightly (plus other fixes)
Date: Thu, 19 Nov 2020 23:01:54 +0000
Message-ID: <103740.c730691081@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740#issuecomment-730691081
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That has been fixed. \o/

I think it's a bit late now to merge master in, if we did that now, we won‘t have reasonable hydra infos tomorrow.

I wish we had a way for hydra to tell us which jobs fail now which built successfully last week. So we could have a look at which of them should also be fixed …
