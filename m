From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Thu, 13 May 2021 12:03:09 +0000
Message-ID: <122719.c840511285@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-840511285
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew, conflicting files `pkgs/development/haskell-modules/hackage-packages.nix` seems like a bad sign.

Edit: Ah, that was my fault I merged the taffybar change into master. Mea culpa. I’ll merge master into haskell-updates and resolve the merge conflict manually.
