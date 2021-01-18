From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.graphviz: 0.14.1 -> 0.16
Date: Mon, 18 Jan 2021 22:25:32 +0000
Message-ID: <109507.c762496086@nixpkgs.nixlore.dev>
In-Reply-To: <109507@nixpkgs.nixlore.dev>
References: <109507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109507#issuecomment-762496086
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @abbradar regarding the useless `substituteInPlace` in `pythonPackages.mxnet`. You could file an issue upstream to loosen the bound on the remaining `graphviz`.
