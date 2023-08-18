From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix `arion-compose` on `haskell-updates`
Date: Fri, 18 Aug 2023 08:22:50 +0000
Message-ID: <249870.c1683548905@nixpkgs.nixlore.dev>
In-Reply-To: <249870@nixpkgs.nixlore.dev>
References: <249870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249870#issuecomment-1683548905
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assert is meant as a reminder to drop the code. The correct change is https://github.com/NixOS/nixpkgs/pull/249708/commits/d6bd89869e0bfaaa200907d77aeecf65dd3c5f10.
