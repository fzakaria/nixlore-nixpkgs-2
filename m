From: "TristanCacqueray" <TristanCacqueray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc96.hourglass: pull test fix
Date: Sat, 22 Apr 2023 14:43:53 +0000
Message-ID: <227625.c1518676389@nixpkgs.nixlore.dev>
In-Reply-To: <227625@nixpkgs.nixlore.dev>
References: <227625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227625#issuecomment-1518676389
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we already accepted such fix for foundation, I'm proposing a similar patch for hourglass. Though this time it's just affecting the tests, so I'd be happy to use `dontCheck` instead if you prefer.
