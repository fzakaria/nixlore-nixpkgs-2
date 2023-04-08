From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Sat, 08 Apr 2023 15:43:34 +0000
Message-ID: <225054.c1500917710@nixpkgs.nixlore.dev>
In-Reply-To: <225054@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#issuecomment-1500917710
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > you have to update the outputHash on every _change_ and update to the vendor derivation
> 
> Right, @Artturin, I cleared the outputHash and ran `nix build .#phpactor -L` and put what it output into outputHash.
> 
> Is it not building for you now?

didn't notice you already did it
