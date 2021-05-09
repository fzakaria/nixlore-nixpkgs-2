From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to use cargo-binutils ?
Date: Sun, 09 May 2021 00:57:22 +0000
Message-ID: <122166.c835603995@nixpkgs.nixlore.dev>
In-Reply-To: <122166@nixpkgs.nixlore.dev>
References: <122166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122166#issuecomment-835603995
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading some more on the repo, it looks like cargo bin utils has a dependency on llvm-tools-preview.
Perhaps you have this installed already on your computer?
I know nothing about compilers, however it seems that just adding llvm as a dependency in the shell is not enough.
If you know the right dependency, I can give it a try.
