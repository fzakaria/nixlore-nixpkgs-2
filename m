From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Wed, 10 Aug 2022 02:50:41 +0000
Message-ID: <184488.c1210088903@nixpkgs.nixlore.dev>
In-Reply-To: <184488@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#issuecomment-1210088903
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WerWolv thanks for both imhex and supporting the packaging efforts here.

It would be fantastic if imhex supported looking for plugins under PREFIX/share/imhex (or similar) out of the box so that the the files installed through `make install` are available/usable.
