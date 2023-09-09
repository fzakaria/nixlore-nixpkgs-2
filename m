From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Sat, 09 Sep 2023 06:24:04 +0000
Message-ID: <235226.c1712430809@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#issuecomment-1712430809
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ready for review again.

The main changes are.
- Update from 1.2 to 1.2.1
- Adopt Sandro's comments (with some exceptions)
- Use cuda-redist

@SuperSandro2000, @NixOS/cuda-maintainers Could you review this PR again?
