From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yajl: 2.1.0 -> unstable-2022-04-20
Date: Wed, 27 Sep 2023 06:21:59 +0000
Message-ID: <257470.c1736773686@nixpkgs.nixlore.dev>
In-Reply-To: <257470@nixpkgs.nixlore.dev>
References: <257470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257470#issuecomment-1736773686
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until the patch is accepted or the PR is closed, it's best to still have the patch file in Nixpkgs directly, because if you at some point force push to the PR branch, GitHub will GC the old commits, and then we won't be able to fetch the patch any more.
