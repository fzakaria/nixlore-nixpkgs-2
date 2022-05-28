From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: stabilize USB EHCI
Date: Sat, 28 May 2022 19:44:00 +0000
Message-ID: <172070.c1140320396@nixpkgs.nixlore.dev>
In-Reply-To: <172070@nixpkgs.nixlore.dev>
References: <172070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172070#issuecomment-1140320396
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hopefully it'll also be picked up on the mailing list, but I've no clue how busy it is and how well managed the process for qemu is.

IME for the best shot at getting QEMU patches in, you want to submit during the stabilisation process — i.e., as soon as possible after the first RC for the next release comes out.  During that time the maintainers are particularly on the lookout for small bugfix patches.  So @raboof if you don't hear back on your patch, I'd suggest resending it some time shortly after [2022-07-19](https://lore.kernel.org/qemu-devel/CAFEAcA80ABJ+RXFeoH4mo5yJk5oNh4Zc5QTBN35vVOL4eg0cNQ@mail.gmail.com/).
