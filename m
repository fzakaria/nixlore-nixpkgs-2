From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Sat, 24 Apr 2021 12:23:34 +0000
Message-ID: <107594.c826085037@nixpkgs.nixlore.dev>
In-Reply-To: <107594@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#issuecomment-826085037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think `hostPlatform.isRiscV` is what you want.
