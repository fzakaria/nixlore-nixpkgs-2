From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.8.3, 8.8.4, 8.10.1: disable profiled builds on aarch64 to avoid 2GB output limit (backport)
Date: Fri, 31 Jul 2020 19:50:37 +0000
Message-ID: <94372.c667322057@nixpkgs.nixlore.dev>
In-Reply-To: <94372@nixpkgs.nixlore.dev>
References: <94372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94372#issuecomment-667322057
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build haskell.compiler.ghc883 haskell.compiler.ghc884 haskell.compiler.ghc8101
