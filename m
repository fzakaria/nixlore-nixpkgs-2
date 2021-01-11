From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramboxpro: Migrate to using an AppImage
Date: Mon, 11 Jan 2021 14:57:03 +0000
Message-ID: <108787.c758004053@nixpkgs.nixlore.dev>
In-Reply-To: <108787@nixpkgs.nixlore.dev>
References: <108787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108787#issuecomment-758004053
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went and gave a try to converting both `rambox` and `rambox-pro` to use AppImage. This simplificated the derivation a lot: https://github.com/NixOS/nixpkgs/pull/109020
