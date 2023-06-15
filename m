From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Thu, 15 Jun 2023 21:23:21 +0000
Message-ID: <235624.c1593740895@nixpkgs.nixlore.dev>
In-Reply-To: <235624@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#issuecomment-1593740895
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I won't be able to build/test this myself soon but if ofborg is happy I feel good about merging this (the LLVM changes that is); 16.0.5 → 16.0.6 was a [very small release](https://github.com/llvm/llvm-project/compare/llvmorg-16.0.5...llvmorg-16.0.6).

---

@ofborg build llvmPackages_16
