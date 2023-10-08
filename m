From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sun, 08 Oct 2023 21:06:50 +0000
Message-ID: <258614.c1752161790@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1752161790
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius, in addition to the above messages, I was also able to test armv6l and armv7l which also worked.

> Can you test the following scenarios (or find someone to help you test them):
>     * [x]  Cross to aarch64-linux
>     * [x]  Cross to armv7l
>     * [x]  Static LLVM binary (I don't remember if we support it)
