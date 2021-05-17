From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM output reorganization makes bfd unable to find LLVMGold.so
Date: Mon, 17 May 2021 13:49:08 +0000
Message-ID: <123361.c842340093@nixpkgs.nixlore.dev>
In-Reply-To: <123361@nixpkgs.nixlore.dev>
References: <123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123361#issuecomment-842340093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just remember that most llvm changes will be a stdenv-rebuild for darwin.
