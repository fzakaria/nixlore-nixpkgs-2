From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: Drop python-modules ownership
Date: Sat, 11 Feb 2023 09:53:29 +0000
Message-ID: <215741.r1294487833@nixpkgs.nixlore.dev>
In-Reply-To: <215741@nixpkgs.nixlore.dev>
References: <215741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215741#pullrequestreview-1294487833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, for contributors it must surely be confusing to think that we'd be maintaining those expressions as well. It would be nice if it was possible to say "we're owners of the directories, but not it's contents", whatever that would mean really. The amount of mails is indeed bizarre these days. 

New packages we would still be notified about due to `python-packages.nix` ownership, but I think that is fine.

Reviewed-by: FRidh <FRidh@users.noreply.github.com>
