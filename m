From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change hashes to SRI format
Date: Wed, 21 Sep 2022 13:45:40 +0000
Message-ID: <176283.c1253735606@nixpkgs.nixlore.dev>
In-Reply-To: <176283@nixpkgs.nixlore.dev>
References: <176283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176283#issuecomment-1253735606
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this since the RFC is still under discussion. It is (as of writing this) just a proposal and there hasn't even been a shepherd discussion yet. We should defer any (treewide) actions until we have come to a decision.

I specifically want to avoid a situation as with the version format RFC where facts were created in nixpkgs and it later turned out that the actions taken were not necessarily the way to go.
