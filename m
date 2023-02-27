From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wasmer*: Fix build with maturin 0.14
Date: Mon, 27 Feb 2023 17:01:26 +0000
Message-ID: <218644.c1446698258@nixpkgs.nixlore.dev>
In-Reply-To: <218644@nixpkgs.nixlore.dev>
References: <218644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218644#issuecomment-1446698258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218644` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python310Packages.wasmer-compiler-llvm (python310Packages.wasmerPackages.wasmer-compiler-llvm)
- python311Packages.ariadne
- python311Packages.wasmer-compiler-llvm (python311Packages.wasmerPackages.wasmer-compiler-llvm)

  18 packages built:

- netbox
- python310Packages.ariadne
- python310Packages.django-graphiql-debug-toolbar
- python310Packages.fastdiff
- python310Packages.graphene
- python310Packages.graphene-django
- python310Packages.snapshottest
- python310Packages.wasmer (python310Packages.wasmerPackages.wasmer)
- python310Packages.wasmer-compiler-cranelift (python310Packages.wasmerPackages.wasmer-compiler-cranelift)
- python310Packages.wasmer-compiler-singlepass (python310Packages.wasmerPackages.wasmer-compiler-singlepass)
- python311Packages.django-graphiql-debug-toolbar
- python311Packages.fastdiff
- python311Packages.graphene
- python311Packages.graphene-django
- python311Packages.snapshottest
- python311Packages.wasmer (python311Packages.wasmerPackages.wasmer)
- python311Packages.wasmer-compiler-cranelift (python311Packages.wasmerPackages.wasmer-compiler-cranelift)
- python311Packages.wasmer-compiler-singlepass (python311Packages.wasmerPackages.wasmer-compiler-singlepass)
