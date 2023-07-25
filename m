From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 3.3.5 -> 4.1.0
Date: Tue, 25 Jul 2023 00:35:58 +0000
Message-ID: <243385.c1648800031@nixpkgs.nixlore.dev>
In-Reply-To: <243385@nixpkgs.nixlore.dev>
References: <243385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243385#issuecomment-1648800031
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response.
I think it is good to use the same source to be able to update at the same time.
Can we add `-D__BUILD_FOR_PYTHON=ON` to cmakeFlags to build?
