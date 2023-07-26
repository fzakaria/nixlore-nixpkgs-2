From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polaris-web: use buildNpmPackage
Date: Wed, 26 Jul 2023 06:04:24 +0000
Message-ID: <245489.r1546887486@nixpkgs.nixlore.dev>
In-Reply-To: <245489@nixpkgs.nixlore.dev>
References: <245489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245489#pullrequestreview-1546887486
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can drop `meta.platforms` now that we use buildNpmPackages.
