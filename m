From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger_1_29_2: fix dependency toward hledger-lib
Date: Tue, 23 May 2023 14:19:40 +0000
Message-ID: <233623.r1439827384@nixpkgs.nixlore.dev>
In-Reply-To: <233623@nixpkgs.nixlore.dev>
References: <233623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233623#pullrequestreview-1439827384
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

hackage-packages.nix is generated and will be rolled back.

Such changes need to be implemented using an override in one of the overlays applied to the package set.
