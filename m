From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.s390.stdenv` broken by #238154
Date: Mon, 23 Oct 2023 07:18:10 +0000
Message-ID: <243614.c1774571531@nixpkgs.nixlore.dev>
In-Reply-To: <243614@nixpkgs.nixlore.dev>
References: <243614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243614#issuecomment-1774571531
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is specifically in `pkgsCross.s390.stdenv.cc.cc.libgcc.stdenv.cc.cc`
