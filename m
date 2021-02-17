From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 16:27:48 +0000
Message-ID: <113402.c780678672@nixpkgs.nixlore.dev>
In-Reply-To: <113402@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#issuecomment-780678672
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction: that will not solve the issue since 1. GitHub changes the tarball generation from time to time and 2. fetchFromGitHub already does a fetchzip.
