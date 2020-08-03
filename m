From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11: start with 11.0.0rc2
Date: Mon, 03 Aug 2020 10:58:04 +0000
Message-ID: <94204.c667957332@nixpkgs.nixlore.dev>
In-Reply-To: <94204@nixpkgs.nixlore.dev>
References: <94204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94204#issuecomment-667957332
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get
```
CMake Error at CMakeLists.txt:4 (message):
  libc++abi now requires being built in a monorepo layout with libcxx
  available
```

On macOS.
