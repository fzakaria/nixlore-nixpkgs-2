From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Fri, 27 Jan 2023 15:34:25 +0000
Message-ID: <162385.c1406665577@nixpkgs.nixlore.dev>
In-Reply-To: <162385@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#issuecomment-1406665577
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to clean up the history but other than that this should be good to go I think.

`ocaml-r` and `alt-ergo` (alt-ergo fix is here on opam: https://github.com/ocaml/opam-repository/pull/2317) can be their own PRs I think since they are fixes for what was broken before.
