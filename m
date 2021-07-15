From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt missing many libs on i686
Date: Thu, 15 Jul 2021 17:00:47 +0000
Message-ID: <97688.c880864544@nixpkgs.nixlore.dev>
In-Reply-To: <97688@nixpkgs.nixlore.dev>
References: <97688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97688#issuecomment-880864544
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this while trying to build a ThreadSanitizer-enabled object on Darwin with LLVM 7.
