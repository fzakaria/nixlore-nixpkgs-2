From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk*: Make bootstrap headless
Date: Mon, 03 Oct 2022 16:46:32 +0000
Message-ID: <192632.c1265740680@nixpkgs.nixlore.dev>
In-Reply-To: <192632@nixpkgs.nixlore.dev>
References: <192632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192632#issuecomment-1265740680
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only `./pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix` has `gtkSupport`
`./pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix` doesn't
