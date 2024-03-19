From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Tue, 19 Mar 2024 07:00:15 +0000
Message-ID: <178717.rc1529828521@nixpkgs.nixlore.dev>
In-Reply-To: <178717.patch.8a8d07bc1538@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.patch.8a8d07bc1538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1529828521
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/writeClosure-union.nix b/pkgs/build-support/trivial-builders/test/writeClosure-union.nix

(I've been waiting for the darwin check and couldn't resist posting a) Nit: might as well use `nixpkgs#nixfmt-rfc-style` for the new files:) But let's maybe not reset Ofborg
