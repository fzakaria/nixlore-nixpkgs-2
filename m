From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Wed, 15 Feb 2023 15:31:25 +0000
Message-ID: <205814.r1299728861@nixpkgs.nixlore.dev>
In-Reply-To: <205814@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#pullrequestreview-1299728861
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding the workaround for gdkpixbuf should work in the sense that it'll fix itself as soon as the PR [arrives](https://nixpk.gs/pr-tracker.html?pr=216181) in the relevant branch(es).
