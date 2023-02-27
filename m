From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lld: build with 2M stack size on musl
Date: Mon, 27 Feb 2023 19:37:09 +0000
Message-ID: <218657.c1446948821@nixpkgs.nixlore.dev>
In-Reply-To: <218657@nixpkgs.nixlore.dev>
References: <218657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218657#issuecomment-1446948821
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd really appreciate a comment here explaining why this is necessary (perhaps with a link to [this](https://wiki.musl-libc.org/functional-differences-from-glibc.html#Thread-stack-size) (and maybe [this](https://bugs.webkit.org/show_bug.cgi?id=225099)/[this](https://gitlab.alpinelinux.org/alpine/aports/-/issues/11086)) and a short snippet saying that the `pkgsMusl.firefox` needs this -- or even just a link to #191372).

Done.  I explained inline rather than linking though, because links rot.
