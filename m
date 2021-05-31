From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim libc on all platforms
Date: Mon, 31 May 2021 09:12:15 +0000
Message-ID: <122416.c851346940@nixpkgs.nixlore.dev>
In-Reply-To: <122416@nixpkgs.nixlore.dev>
References: <122416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122416#issuecomment-851346940
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another interesting alternative to glibc: https://github.com/jart/cosmopolitan

cosmopolitan libc creates (static) polyglot executables that can run on Linux + Mac + Windows + FreeBSD + OpenBSD + NetBSD + BIOS (without recompiling)
