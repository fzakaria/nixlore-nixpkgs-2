From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Backport Mesa 21.1.x to 21.05
Date: Fri, 23 Jul 2021 07:56:40 +0000
Message-ID: <130786.c885466630@nixpkgs.nixlore.dev>
In-Reply-To: <130786@nixpkgs.nixlore.dev>
References: <130786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130786#issuecomment-885466630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather keep it.

@primeos: any opinion on whether to keep mesa on llvm 11 or switch it to 12 with this update?  (_Only_ for mesa, I mean.  On NixPkgs master you switched _latest [a month ago](https://hydra.nixos.org/job/nixpkgs/trunk/llvmPackages_latest.llvm.x86_64-linux).)  Related: #130529.
