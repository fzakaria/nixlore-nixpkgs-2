From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: init at unstable-2021-03-09
Date: Sun, 14 Mar 2021 01:46:28 +0000
Message-ID: <116253.c798815413@nixpkgs.nixlore.dev>
In-Reply-To: <116253@nixpkgs.nixlore.dev>
References: <116253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116253#issuecomment-798815413
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pacman99
cargoSetupHook is the proper way to use rust in mixed projects
https://github.com/NixOS/nixpkgs/issues/114659#issuecomment-787458824
https://github.com/NixOS/nixpkgs/pull/114678
https://nixos.org/manual/nixpkgs/unstable/#compiling-non-rust-packages-that-include-rust-code
