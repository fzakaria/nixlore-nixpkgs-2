From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-serve: fix NIX_SECRET_KEY_FILE
Date: Thu, 02 Dec 2021 15:46:30 +0000
Message-ID: <148201.c984750494@nixpkgs.nixlore.dev>
In-Reply-To: <148201@nixpkgs.nixlore.dev>
References: <148201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148201#issuecomment-984750494
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the test fails with `vm-test-run-nix-ssh-serve> client # error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override`
> 
> I cannot reproduce this error locally, can you?

yes at https://github.com/nixos/nixpkgs/commit/a78dd785b29bbbcad5490282308b9dbdc244a0f3
