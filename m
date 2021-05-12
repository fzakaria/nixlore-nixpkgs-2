From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Allow the linker to be chosen independently
Date: Wed, 12 May 2021 22:19:20 +0000
Message-ID: <122778.c840131428@nixpkgs.nixlore.dev>
In-Reply-To: <122778@nixpkgs.nixlore.dev>
References: <122778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122778#issuecomment-840131428
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122778` at 168194cc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages skipped due to time constraints:

- adoptopenjdk-icedtea-web
- chromium
- clickhouse
- firefox-esr-78-unwrapped (firefoxPackages.firefox-esr-78)
- xulrunner (firefox-unwrapped)
- llvmPackages_9.clangNoCompilerRt (haskellPackages.llvmPackages.clangNoCompilerRt)
- llvmPackages_9.clangNoCompilerRtWithLibc (haskellPackages.llvmPackages.clangNoCompilerRtWithLibc)
- llvmPackages_9.clangNoLibc (haskellPackages.llvmPackages.clangNoLibc)
- llvmPackages_9.clangNoLibcxx (haskellPackages.llvmPackages.clangNoLibcxx)
- llvmPackages_9.clangUseLLVM (haskellPackages.llvmPackages.clangUseLLVM)
- ...

  3 packages built successfully:

- bintools
- bintools-unwrapped
- bintoolsNoLibc
