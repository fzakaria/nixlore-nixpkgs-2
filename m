From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_15.libcxx: specify `LIBCXX_CXX_ABI_{LIBRARY_PATH,INCLUDE_PATHS}` for all cxxabis
Date: Thu, 04 May 2023 04:18:49 +0000
Message-ID: <216273.c1534076660@nixpkgs.nixlore.dev>
In-Reply-To: <216273@nixpkgs.nixlore.dev>
References: <216273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216273#issuecomment-1534076660
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any word on when this can be merged? I have a package requiring LLVM 15 which I am unable to build without this patch.

I also needed the change mentioned by @LogicalOverflow [here](https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1431745905).
