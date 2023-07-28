From: "sebkur" <sebkur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: use tor binary shipped by upstream
Date: Fri, 28 Jul 2023 14:29:39 +0000
Message-ID: <245398.c1655789109@nixpkgs.nixlore.dev>
In-Reply-To: <245398@nixpkgs.nixlore.dev>
References: <245398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245398#issuecomment-1655789109
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our next release will most likely include a tor binary that no longer depends on zstd by the way. Adding some kind of workaround for this version however still seems to make sense to me.
