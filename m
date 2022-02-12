From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-canary: 0.0.132 -> 0.0.133
Date: Sat, 12 Feb 2022 18:12:22 +0000
Message-ID: <159112.c1037362884@nixpkgs.nixlore.dev>
In-Reply-To: <159112@nixpkgs.nixlore.dev>
References: <159112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159112#issuecomment-1037362884
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the backport didn't fail because you deleted the branch, instead it failed because i didn't backport https://github.com/NixOS/nixpkgs/pull/155798
after i merge the backport pr i'll readd the label to this
