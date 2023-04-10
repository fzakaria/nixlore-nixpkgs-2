From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.4.6 -> 2.5.2
Date: Mon, 10 Apr 2023 00:50:12 +0000
Message-ID: <225411.c1501259553@nixpkgs.nixlore.dev>
In-Reply-To: <225411@nixpkgs.nixlore.dev>
References: <225411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225411#issuecomment-1501259553
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why you need another new PR just a few hours after the PDM release.
It seems to me that the `installer` should not be removed as it will be updated with `poetry` and might break the package again.
