From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: propagate libiconv on darwin
Date: Mon, 14 Nov 2022 19:21:50 +0000
Message-ID: <190093.c1314260330@nixpkgs.nixlore.dev>
In-Reply-To: <190093@nixpkgs.nixlore.dev>
References: <190093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190093#issuecomment-1314260330
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does! In fact, [my issue](https://github.com/rust-lang/libc/issues/2870) made it happen :)

@tjni If you end up doing the 1.66 bump, I'd appreciate a poke about this then. Thanks!
