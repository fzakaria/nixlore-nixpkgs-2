From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.llvm: fix building on older CPUs
Date: Sat, 17 Apr 2021 17:30:59 +0000
Message-ID: <119678.c821858233@nixpkgs.nixlore.dev>
In-Reply-To: <119678@nixpkgs.nixlore.dev>
References: <119678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119678#issuecomment-821858233
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's already being reported... somewhwat:
```
02:01 <lukegb> samueldr: #119678 will probably fix the LLVM-on-wendy, but it also makes me sad. I'm waiting for the LLVM folks to create me a Bugzilla account so I can file a bug :/
```
 - https://logs.nix.samueldr.com/nixos/2021-04-17#4867970

Looks like reporting something to LLVM is a big task!
