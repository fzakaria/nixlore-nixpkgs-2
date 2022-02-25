From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Fri, 25 Feb 2022 08:40:17 +0000
Message-ID: <143320.c1050648511@nixpkgs.nixlore.dev>
In-Reply-To: <143320@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#issuecomment-1050648511
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I have now removed the problematic files from this PR so that we just add the tezos-node and some refactors in the underlying ocamlPackages to make it easier to maintain in the future.
