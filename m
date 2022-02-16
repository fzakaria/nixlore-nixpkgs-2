From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnustep-base pulls in clang, llvm-lib and a bunch of -dev deps
Date: Wed, 16 Feb 2022 11:45:53 +0000
Message-ID: <117208.c1041404811@nixpkgs.nixlore.dev>
In-Reply-To: <117208@nixpkgs.nixlore.dev>
References: <117208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117208#issuecomment-1041404811
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These dependencies are also creeping into `gnustep.base`, so for example `unar`, a simple CLI pulls in 1.4 gigs of dependencies.
