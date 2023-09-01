From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Fri, 01 Sep 2023 19:22:51 +0000
Message-ID: <252244.c1703225667@nixpkgs.nixlore.dev>
In-Reply-To: <252244@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1703225667
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a quick Googling I found this:

https://github.com/Homebrew/legacy-homebrew/issues/43330

https://github.com/d12frosted/homebrew-emacs-plus/issues/351

https://trac.macports.org/ticket/64162#no1

Maybe this should be the case of using LLVM/Clang to build in Darwin too?
