From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.ghc8102Binary: fix extra inputs, fix ofborg eval
Date: Sat, 26 Sep 2020 08:22:23 +0000
Message-ID: <98808.c699457928@nixpkgs.nixlore.dev>
In-Reply-To: <98808@nixpkgs.nixlore.dev>
References: <98808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98808#issuecomment-699457928
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'll submit a fix adding it to `integerSimpleExcludes` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/haskell-packages.nix#L5) later, I want to try fixing `aarch64` build as well.
