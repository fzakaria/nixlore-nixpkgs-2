From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update libclc
Date: Fri, 29 May 2020 22:58:22 +0000
Message-ID: <89187.c636227881@nixpkgs.nixlore.dev>
In-Reply-To: <89187@nixpkgs.nixlore.dev>
References: <89187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89187#issuecomment-636227881
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm not sure what you mean by "included in the LLVM infrastructure"

maintain it as LLVM subproject, like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/10/openmp.nix in that directory, so it will get updated when LLVM is

thanks for looking into it!
