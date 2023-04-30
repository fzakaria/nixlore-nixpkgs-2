From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: Enable loongarch64-linux
Date: Sun, 30 Apr 2023 15:54:37 +0000
Message-ID: <229073.c1529059390@nixpkgs.nixlore.dev>
In-Reply-To: <229073@nixpkgs.nixlore.dev>
References: <229073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229073#issuecomment-1529059390
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To build `pkgsCross.loongarch64-linux.python3Packages.setuptools`, just add the patch [python/cpython#30939](https://github.com/python/cpython/pull/30939) to pkgs/development/interpreters/python/cpython/default.nix.
> 
> (And that deserves another PR, I think.)

yes, i know
Just wondering if it's going to be a little bit of a problem after the merger, although it doesn't seem to be going to happen at the moment

Even so, let me have a try :-)
