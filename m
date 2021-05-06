From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kubernetes: extract module from nixpkgs into out-of-tree flake
Date: Thu, 06 May 2021 02:40:00 +0000
Message-ID: <115179.c833182760@nixpkgs.nixlore.dev>
In-Reply-To: <115179@nixpkgs.nixlore.dev>
References: <115179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115179#issuecomment-833182760
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs is a mono-repo; pulling a module out of it defeats the mono-repo.

LDTMRT: Let's defeat the mono-repo then. :wink: Jokes aside: in my opinion, the _abstract benefits_ of a mono-repo are not compensating the _concrete pains_ (described by various individuals above) with the in-tree kubernetes implementation.
