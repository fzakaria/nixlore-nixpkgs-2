From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP: All SSL/TLS BINDs fail in nixos-unstable
Date: Mon, 06 Nov 2023 10:35:43 +0000
Message-ID: <258833.c1794524563@nixpkgs.nixlore.dev>
In-Reply-To: <258833@nixpkgs.nixlore.dev>
References: <258833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258833#issuecomment-1794524563
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check whether reverting that change fixes the issue?

I have not reverted it, simply due to the sheer size of the merge. But using the direct parent commit works correctly.
