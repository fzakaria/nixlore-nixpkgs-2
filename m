From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.packages.ghcjs.ghcjs-base:_0.2.0.3_?= =?utf-8?q?=E2=86=92_0.2.1.0?=
Date: Mon, 13 Jun 2022 08:35:50 +0000
Message-ID: <177489.c1153636761@nixpkgs.nixlore.dev>
In-Reply-To: <177489@nixpkgs.nixlore.dev>
References: <177489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177489#issuecomment-1153636761
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test this on `release-22.05`, and then rebase onto `haskell-updates`. I did _not_ build 
it there (don’t want to rebuild ghcjs again…). Not sure if that is reasonable or too lazy. 

Can we use borg to rebuild, or is building ghcjs with borg not acceptable?
