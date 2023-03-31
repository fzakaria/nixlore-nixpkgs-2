From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gupnp_1_6: support cross compilation
Date: Fri, 31 Mar 2023 13:52:30 +0000
Message-ID: <221308.c1491959692@nixpkgs.nixlore.dev>
In-Reply-To: <221308@nixpkgs.nixlore.dev>
References: <221308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221308#issuecomment-1491959692
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think you rebased wrong and that's the reason why there were 5001+ rebuilds labels, though maybe one of these packages is in the stdenv dependency tree and i just don't know it

remember to follow https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging in the future
