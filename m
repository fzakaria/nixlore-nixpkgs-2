From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Sat, 31 Jul 2021 10:23:53 +0000
Message-ID: <132199.c890326098@nixpkgs.nixlore.dev>
In-Reply-To: <132199@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#issuecomment-890326098
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs to target staging. :) Adding the patch causes a rebuild on every platform.

We have hydra builds for all plattforms on haskell-updates. So you can just target the haskell-updates branch.
