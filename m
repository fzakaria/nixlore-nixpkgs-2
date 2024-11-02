From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: jit support
Date: Sat, 02 Nov 2024 19:40:02 +0000
Message-ID: <125260.c2453106995@nixpkgs.nixlore.dev>
In-Reply-To: <125260@nixpkgs.nixlore.dev>
References: <125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125260#issuecomment-2453106995
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But @daniels just to make sure, are you capable of reducing the closure size of `ruby_3_2` if you disable JIT? Your complain is only about the lack of this variant in the binary cache?
