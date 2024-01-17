From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Wayland does not find colord
Date: Wed, 17 Jan 2024 21:57:05 +0000
Message-ID: <188991.c1896987009@nixpkgs.nixlore.dev>
In-Reply-To: <188991@nixpkgs.nixlore.dev>
References: <188991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188991#issuecomment-1896987009
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up: with Plasma 6 colord seems to no longer be needed, since you can simply set an ICC profile in Display Settings. Leaving this open until Plasma 6 is merged, just in case.
