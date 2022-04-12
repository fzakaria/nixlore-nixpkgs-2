From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.x86_64-darwin.hello fails with infinite recursion at stdenv/generic/make-derivation.nix
Date: Tue, 12 Apr 2022 22:17:33 +0000
Message-ID: <165804.c1097283771@nixpkgs.nixlore.dev>
In-Reply-To: <165804@nixpkgs.nixlore.dev>
References: <165804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165804#issuecomment-1097283771
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a message saying that it's unsupported could be given instead of producing a stack overflow?
