From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.pnpm: 8.2.0 -> 8.3.1
Date: Fri, 21 Apr 2023 01:25:56 +0000
Message-ID: <227335.c1517128391@nixpkgs.nixlore.dev>
In-Reply-To: <227335@nixpkgs.nixlore.dev>
References: <227335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227335#issuecomment-1517128391
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks fine. (#224679 may include this update.)

As suggested in the [previous PR](https://github.com/NixOS/nixpkgs/pull/224851#issuecomment-1499225242), it may be better to use "buildNpmPackage" to manage this package now.
