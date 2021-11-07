From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_*: updates and cleanup
Date: Sun, 07 Nov 2021 00:02:12 +0000
Message-ID: <141056.c962526373@nixpkgs.nixlore.dev>
In-Reply-To: <141056@nixpkgs.nixlore.dev>
References: <141056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141056#issuecomment-962526373
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd somehow missed the rebuild count. I think this is polkit's dependency on 78? Would it make sense to pull 78 out of this pr and combine its freshening with [riscv support](https://github.com/NixOS/nixpkgs/pull/125301) on staging?
