From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ubootTools
Date: Sun, 09 Jul 2023 00:28:57 +0000
Message-ID: <241641.c1627554517@nixpkgs.nixlore.dev>
In-Reply-To: <241641@nixpkgs.nixlore.dev>
References: <241641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241641#issuecomment-1627554517
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is a commit or NixOS version where this was working? When I `nix build .#pkgsCross.aarch64-multiplatform.ubootTools`, it's broken going back at least as far as 22.05.
