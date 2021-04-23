From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Fri, 23 Apr 2021 17:40:49 +0000
Message-ID: <107594.c825814236@nixpkgs.nixlore.dev>
In-Reply-To: <107594@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#issuecomment-825814236
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know how I would override this attribute? I'd like to bump the version of llvmPackages for riscv64 (since llvm 7 doesn't exist for that platform) but I'm not sure where to bump it.
