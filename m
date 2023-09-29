From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Fri, 29 Sep 2023 12:44:45 +0000
Message-ID: <256638.c1740840837@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#issuecomment-1740840837
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also probably feasible to enhance the update-script to use [their atom feeds](https://evilpiepirate.org/git/bcachefs.git/atom/?h=master) instead of fetching the git on every run.

But let's keep update-script suggestions in another PR to reduce the review size?
