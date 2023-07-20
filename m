From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters: fix condition
Date: Thu, 20 Jul 2023 04:00:55 +0000
Message-ID: <244403.r1538390229@nixpkgs.nixlore.dev>
In-Reply-To: <244403@nixpkgs.nixlore.dev>
References: <244403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244403#pullrequestreview-1538390229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebuilt:
- [x] `x86_64-linux` workstation (native, no eval change)
- [x] `mips64el-linux-gnuabi64` router (cross from `x86_64-linux`)
- [x] `aarch64-multiplatform` laptop (cross from `x86_64-linux`) (still running)
- [x] `test.cross.sanity` cross-compilation tests (still running)

Reviewed-by: ghost <ghost@users.noreply.github.com>
