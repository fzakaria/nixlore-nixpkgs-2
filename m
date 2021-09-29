From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 29 Sep 2021 03:07:30 +0000
Message-ID: <132617.c929788406@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-929788406
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to collaborate to continue to make this composable.
I envision a way where you "stack" features onto the minimalShell setup for various features you want.
(Stdenv.mkDerivation would be just a prebuilt stack)

Didn't get a chance to chat more with @zimbatm more about it.
