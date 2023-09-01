From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Fri, 01 Sep 2023 14:18:23 +0000
Message-ID: <238154.c1702823011@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1702823011
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another regression is `pkgCross.loongarch64-linux.stdenv` reported by jiegec: https://github.com/NixOS/nixpkgs/issues/252590
