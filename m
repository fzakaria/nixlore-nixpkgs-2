From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: Move to catch2 to support aarch64-darwin
Date: Sun, 21 Nov 2021 19:19:15 +0000
Message-ID: <146843.c974877268@nixpkgs.nixlore.dev>
In-Reply-To: <146843@nixpkgs.nixlore.dev>
References: <146843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146843#issuecomment-974877268
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works on `aarch64-darwin`

```
[100%] Built target run_tests
running tests
/private/tmp/nix-build-arc_unpacker-unstable-2021-05-17.drv-0/source /private/tmp/nix-build-arc_unpacker-unstable-2021-05-17.drv-0/source/build
===============================================================================
All tests passed (8770 assertions in 317 test cases)

/private/tmp/nix-build-arc_unpacker-unstable-2021-05-17.drv-0/source/build
```
could you please check on `aarch64-linux`?
