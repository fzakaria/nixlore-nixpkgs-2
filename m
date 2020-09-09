From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Wed, 09 Sep 2020 14:35:24 +0000
Message-ID: <95425.c689604305@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-689604305
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but this does not seem to have worked for me. My set up is in shell.nix file that is pulling in the same version as in the nix/default.nix, but it still errors when trying to the shell provided R with the glibc error.

https://gitlab.com/shakebook-site/shakebook-site.gitlab.io/-/tree/6398cef1267508cc702407e754d728332ea4cbab
