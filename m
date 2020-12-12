From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-language-server: 027fq67 -> 15hyscf
Date: Sat, 12 Dec 2020 11:52:43 +0000
Message-ID: <106705.c743744888@nixpkgs.nixlore.dev>
In-Reply-To: <106705@nixpkgs.nixlore.dev>
References: <106705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106705#issuecomment-743744888
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing of course … hls right now doesn‘t build on hydra, because there is a build problem with ghcide. Nothing very complicated to fix but something we need to do before we can test this.
