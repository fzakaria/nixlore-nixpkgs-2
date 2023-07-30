From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup-hooks/strip: print strip stderr if command fails
Date: Sun, 30 Jul 2023 18:11:06 +0000
Message-ID: <244400.c1657233760@nixpkgs.nixlore.dev>
In-Reply-To: <244400@nixpkgs.nixlore.dev>
References: <244400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244400#issuecomment-1657233760
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell-init errors are there on master

Maybe this line causes it https://github.com/NixOS/nixpkgs/blob/8e2fc8a27d41e3235fe66f744e0ae25f98eed42f/pkgs/os-specific/linux/libsmbios/default.nix#L38
Building
