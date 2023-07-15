From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Sat, 15 Jul 2023 09:46:58 +0000
Message-ID: <189398.c1636723392@nixpkgs.nixlore.dev>
In-Reply-To: <189398@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#issuecomment-1636723392
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be quite trivial to run the steamtinkerlaunch installer in a derivation to produce the compat tool dir in i.e. a separate output.

What are these vdf files and how would we produce them?
