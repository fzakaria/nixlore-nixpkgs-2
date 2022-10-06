From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: updating all-cabal-hashes do not invalidate callHackage
Date: Thu, 06 Oct 2022 16:44:28 +0000
Message-ID: <194753.c1270394469@nixpkgs.nixlore.dev>
In-Reply-To: <194753@nixpkgs.nixlore.dev>
References: <194753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194753#issuecomment-1270394469
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'v.e updated documentation and also introduced a new tool in `haskell.lib` which generates a link farm pointing to all cabal2nix outputs. This will be a manual process, but it is still convenient for user who really care about keeping the references.
