From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{901,921,HEAD}: fix aarch64-darwin build
Date: Mon, 08 Nov 2021 22:58:00 +0000
Message-ID: <145128.c963649117@nixpkgs.nixlore.dev>
In-Reply-To: <145128@nixpkgs.nixlore.dev>
References: <145128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145128#issuecomment-963649117
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think you need to bother with GHC 9.0.1 for the moment as it doesn't support aarch64-darwin codegen AFAIK?
