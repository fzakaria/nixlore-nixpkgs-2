From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package naming rules
Date: Wed, 10 Nov 2021 11:50:28 +0000
Message-ID: <145344.c965056342@nixpkgs.nixlore.dev>
In-Reply-To: <145344@nixpkgs.nixlore.dev>
References: <145344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145344#issuecomment-965056342
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we have 4 ways to extend package: `git` and `gitFull` `vim` and `vim_configurable` `ffmpeg` and `ffmpeg-full` `gtk4` and `gtk4.dev` It is hard to find all package variation and choose one for new one

i agree with renaming `xFull` packages to `x-full

vim_configurable is a nix configurable version of vim

gtk4.dev is a output of gtk4, not a separate package
