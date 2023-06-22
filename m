From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate static libraries to dev outputs automatically
Date: Thu, 22 Jun 2023 19:04:27 +0000
Message-ID: <164141.c1603175925@nixpkgs.nixlore.dev>
In-Reply-To: <164141@nixpkgs.nixlore.dev>
References: <164141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164141#issuecomment-1603175925
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What should be the behaviour of `lib.getLib`, it's used to sometimes .a files ex: https://github.com/NixOS/nixpkgs/blob/faef939f4688e702dcc950dc2bb35dd175aa2a32/pkgs/servers/invidious/lsquic.nix#L85-L98
