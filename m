From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: add mips64el to list of bootstrap tarballs
Date: Tue, 01 Mar 2022 05:11:09 +0000
Message-ID: <162070.c1055027147@nixpkgs.nixlore.dev>
In-Reply-To: <162070@nixpkgs.nixlore.dev>
References: <162070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1055027147
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would there some way for me to test this? I have powerful x86 machines at my disposal?

Edit: see below https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1055518234

~~So I have a shell script to boot `qemu-system-mips64el`, but I don't think it will be terribly helpful.  After 20 minutes on a 3.2ghz amd64 machine I still don't have the first line of the kernel boot log.~~

Maybe I am missing some secret "qemu, you go fast" switch?  My qemu-fu is not strong.
