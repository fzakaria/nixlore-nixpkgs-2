From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: fix GHCs' user guide build with sphinx >= 6.0
Date: Sun, 26 Feb 2023 19:46:09 +0000
Message-ID: <218496.c1445449456@nixpkgs.nixlore.dev>
In-Reply-To: <218496@nixpkgs.nixlore.dev>
References: <218496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218496#issuecomment-1445449456
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. So you plan to merge this exactly when the sphinx gets updated in python-packages? Does the python-updates branch even build ghc? Ah, well probably not which means that the timing is not very relevant.

Have you tested that the patch applies for all version?
