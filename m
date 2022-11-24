From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint does not play nice in a check derviation
Date: Thu, 24 Nov 2022 09:07:50 +0000
Message-ID: <202614.c1326152971@nixpkgs.nixlore.dev>
In-Reply-To: <202614@nixpkgs.nixlore.dev>
References: <202614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202614#issuecomment-1326152971
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my setup in sops-nix:

https://github.com/Mic92/sops-nix/blob/f72e050c3ef148b1131a0d2df55385c045e4166b/pkgs/lint.nix#L2

I only had to give it a $HOME to work.
