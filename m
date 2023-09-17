From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.lmdb
Date: Sun, 17 Sep 2023 15:48:13 +0000
Message-ID: <255634.c1722505380@nixpkgs.nixlore.dev>
In-Reply-To: <255634@nixpkgs.nixlore.dev>
References: <255634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255634#issuecomment-1722505380
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this seems to have fixed it, thanks :) building a static lmdb seems to work for at least x86_64-linux and aarch64-darwin.
I'll continue my adventure of trying to get murmur to build statically 😅
