From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sat, 05 Aug 2023 08:33:03 +0000
Message-ID: <247245.c1666440864@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1666440864
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, here's where I saw that before:

https://github.com/NixOS/nixpkgs/pull/226081#issuecomment-1507699948

I have a theory on what's going on here.  Will test theory once I have a caught-up build.  LLVM is running its lovely 48,200-case testsuite.
