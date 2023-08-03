From: "luizirber" <luizirber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: init at 4.8.3
Date: Thu, 03 Aug 2023 22:18:21 +0000
Message-ID: <230596.c1664711945@nixpkgs.nixlore.dev>
In-Reply-To: <230596@nixpkgs.nixlore.dev>
References: <230596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230596#issuecomment-1664711945
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this PR is open, `maturin` of nixpkgs is reached 1.0.0 in #230799. This is why the build failed. I can build it by applying these two patches. [sourmash-bio/sourmash@9de27b6](https://github.com/sourmash-bio/sourmash/commit/9de27b6601af209ea69696c21586e755a5ca72c6) [sourmash-bio/sourmash@406b945](https://github.com/sourmash-bio/sourmash/commit/406b94598ec3660408e9d71610c7283e22f81ddf)

Indeed, thanks @natsukium! I will do a new release of the upstream project and update the PyPI download link
