From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ec2: pass -F backing image format as it is now necessary
Date: Wed, 24 Aug 2022 19:35:29 +0000
Message-ID: <187855.c1226160615@nixpkgs.nixlore.dev>
In-Reply-To: <187855@nixpkgs.nixlore.dev>
References: <187855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187855#issuecomment-1226160615
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > image-contents.nix (which seems to be stuck too but succeed?)
> 
> what do you mean?

`nix-build image-contents.nix` does not terminate on my machine, I don't know if this is expected or not.
