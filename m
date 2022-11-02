From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE won't build on i686
Date: Wed, 02 Nov 2022 21:38:04 +0000
Message-ID: <195710.c1301325388@nixpkgs.nixlore.dev>
In-Reply-To: <195710@nixpkgs.nixlore.dev>
References: <195710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195710#issuecomment-1301325388
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but I keep getting conflicting information on this and all of it got me somewhat confused.

What about Nix? If a binary cache for i686 should exist and I'm rebuilding Nixos from a local nixpkgs repo copy set to a revision already built Hydra, for example the latest 22.05 revision from status.nixos.org, it should not be building Nix from scratch, right? It should get it from the binary cache?
