From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdb2pqr: init at 3.6.1
Date: Sat, 20 May 2023 01:33:40 +0000
Message-ID: <231095.c1555415232@nixpkgs.nixlore.dev>
In-Reply-To: <231095@nixpkgs.nixlore.dev>
References: <231095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231095#issuecomment-1555415232
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review.
Added `pythonImportsCheck`.

I think `pythonImportsCheck` is redundant because it passes `pytest`. Should I still check it in this case?
