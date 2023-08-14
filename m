From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pillow & python3Packages.pillow-simd: Fix cross compilation
Date: Mon, 14 Aug 2023 16:59:15 +0000
Message-ID: <249136.c1677710452@nixpkgs.nixlore.dev>
In-Reply-To: <249136@nixpkgs.nixlore.dev>
References: <249136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249136#issuecomment-1677710452
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook should make setuptools available, even when cross-compiling.
