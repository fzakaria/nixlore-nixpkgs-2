From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: extraPostFetch -> postFetch && tests
Date: Wed, 18 May 2022 00:21:43 +0000
Message-ID: <173430.c1129440818@nixpkgs.nixlore.dev>
In-Reply-To: <173430@nixpkgs.nixlore.dev>
References: <173430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173430#issuecomment-1129440818
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`editorconfig-checker -disable-indent-size ./pkgs/development/python-modules/sphinx/default.nix` is not failing for me locally.

and the ci action still fails even if i remove the lines i added so i would not block this pr because of it
