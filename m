From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel cannot be linked with the wrapped lld
Date: Tue, 13 Feb 2024 07:56:36 +0000
Message-ID: <242244.c1940647847@nixpkgs.nixlore.dev>
In-Reply-To: <242244@nixpkgs.nixlore.dev>
References: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244#issuecomment-1940647847
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello, I've submitted a kernel patch to address this problem. since my nix knowledge is limited, i need some help convincing kernel devs that this is the right solution, or if someone from nix thinks there is a better solution, what would be good too.

that said, this is the mailing list thread: https://lore.kernel.org/llvm/20240208012057.2754421-2-yshuiv7@gmail.com/T/#u would appreciate if someone can chime in.

cc: (lld) @dtzWill @Ericson2314 @lovek323 @alyssais @RaitoBezarius @rrbutani @sternenseemann (kernel) @TredwellGit @Ma27 @NeQuissimus @thoughtpolice
