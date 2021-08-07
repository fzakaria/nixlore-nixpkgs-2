From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pkgs.vector doesn't build on master nor release 21.05
Date: Sat, 07 Aug 2021 06:18:42 +0000
Message-ID: <132976.c894612444@nixpkgs.nixlore.dev>
In-Reply-To: <132976@nixpkgs.nixlore.dev>
References: <132976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132976#issuecomment-894612444
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which nixpkgs master commit are you on ?
The jemallocator feature was removed in that commit
https://github.com/NixOS/nixpkgs/commit/55b565d85af803d0fa6ce21563c228687c010cf4#diff-17ff898a2e7393d1df5a1c09c2bb42e54f7cdf1baf6b0c739fc8bc8d454d6047

Are you using nix channels ? Are the channels up to date ?
