From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs29: 29.1-rc1 -> 29.1
Date: Sun, 06 Aug 2023 15:36:11 +0000
Message-ID: <247496.c1666898356@nixpkgs.nixlore.dev>
In-Reply-To: <247496@nixpkgs.nixlore.dev>
References: <247496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247496#issuecomment-1666898356
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres but #247357 also [changes](https://github.com/NixOS/nixpkgs/pull/247357/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L31029) `emacs` to `emacs29`?

But it does this in a dedicated commit, that can be removed if needed.

I was waiting for the confirmation of https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1666598095 in order to discard Emacs 29 upgrade. So, this PR looked and still looks redundant.

> @AndersonTorres please don't go around closing people's PRs. This one seems to intentionally have a smaller scope.

That will be absorbed by the one I wrote before. As I have said, I split the PR in smaller commits to address all of this.
