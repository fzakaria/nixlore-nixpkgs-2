From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shellFor: fix value of NIX_GHC_DOCDIR
Date: Thu, 16 Dec 2021 16:36:21 +0000
Message-ID: <150968.c995984261@nixpkgs.nixlore.dev>
In-Reply-To: <150968@nixpkgs.nixlore.dev>
References: <150968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150968#issuecomment-995984261
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wait. That function was there before your PR, too.^^
So I wouldn‘t impose this issue on you.

Another thing: This doesn‘t need to target staging, I suggest haskell-updates instead. **Make sure to mark the PR as draft before changing merge base to prevent mass highlights from happening.**
