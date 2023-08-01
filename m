From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Tue, 01 Aug 2023 05:39:12 +0000
Message-ID: <246244.c1659600003@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1659600003
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:

Building:
- [x] `x86_64-linux`
- [x] `powerpc64le-linux`
- [x] `aarch64-linux` (cross from `x86_64-linux`)
- [x] `mips64el-linux` mixed `n32`/`64` (cross from `x86_64-linux`)
- [x] `pkgs.tests.cross.sanity`
