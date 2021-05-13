From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hnix: unbreak
Date: Thu, 13 May 2021 09:47:30 +0000
Message-ID: <122706.c840447881@nixpkgs.nixlore.dev>
In-Reply-To: <122706@nixpkgs.nixlore.dev>
References: <122706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122706#issuecomment-840447881
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @NixOS/haskell are you guys happy with this direction? Alternatively we *could* override `relude` and `semialign` hnix takes to newer versions, but I'm not sure if that could cause trouble with propagation.
