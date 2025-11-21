From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabalSdist: Work around cabal#8413
Date: Fri, 21 Nov 2025 01:27:35 +0000
Message-ID: <187726.c3560931001@nixpkgs.nixlore.dev>
In-Reply-To: <187726@nixpkgs.nixlore.dev>
References: <187726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187726#issuecomment-3560931001
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth, I've just stumbled upon the TODO introduced by this PR while browsing the code, so just to let you know that the referenced issue is now closed, and thus maybe `self.ghc` can be removed now. Cheers.
