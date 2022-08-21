From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: fix crash on CC without libc support
Date: Sun, 21 Aug 2022 18:29:33 +0000
Message-ID: <187777.c1221598123@nixpkgs.nixlore.dev>
In-Reply-To: <187777@nixpkgs.nixlore.dev>
References: <187777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187777#issuecomment-1221598123
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested successfully on `pkgsLLVM.llvmPackages.compiler-rt` (`x86_64-linux`).
