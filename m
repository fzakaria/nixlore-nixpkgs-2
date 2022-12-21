From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bloomfilter: patch for GHC >= 9.2
Date: Wed, 21 Dec 2022 12:26:09 +0000
Message-ID: <206842.c1361251456@nixpkgs.nixlore.dev>
In-Reply-To: <206842@nixpkgs.nixlore.dev>
References: <206842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206842#issuecomment-1361251456
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me merge this in for now, just in case there are any Haskell packages that depend on `git-annex` building correctly.  We could always revert this if we want to take an alternative approach.
