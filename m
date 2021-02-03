From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alternative solutions to building ghc compiler from scratch?
Date: Wed, 03 Feb 2021 17:27:43 +0000
Message-ID: <111721.c772683472@nixpkgs.nixlore.dev>
In-Reply-To: <111721@nixpkgs.nixlore.dev>
References: <111721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111721#issuecomment-772683472
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several binary versions available
https://github.com/NixOS/nixpkgs/blob/dfab15bd086ed794229200fe256b836b466b4017/pkgs/top-level/haskell-packages.nix#L50-L56
which use binaries from upstream
https://github.com/NixOS/nixpkgs/blob/dfab15bd086ed794229200fe256b836b466b4017/pkgs/development/compilers/ghc/8.2.2-binary.nix#L39-L42
