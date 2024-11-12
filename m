From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages_rocm.llvm
Date: Tue, 12 Nov 2024 18:00:04 +0000
Message-ID: <247801.c2471218363@nixpkgs.nixlore.dev>
In-Reply-To: <247801@nixpkgs.nixlore.dev>
References: <247801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247801#issuecomment-2471218363
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the debian nix package version `2.17.1+dfsg-1` (12 Oct 2023), sandbox mode can be enabled, and think it should fix this llvm build error.
