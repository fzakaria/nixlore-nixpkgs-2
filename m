From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Mon, 21 Aug 2023 12:11:02 +0000
Message-ID: <246577.c1686212172@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1686212172
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

badd8c3cb8ecf9a99465aac53b40b353f25a8e4a fixed the infinite recursion issue I hit earlier. The git log suggests that you added that fix to LLVM 16 when it landed.
