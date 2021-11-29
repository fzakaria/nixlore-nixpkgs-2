From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.4.2 -> 14.5.0
Date: Mon, 29 Nov 2021 19:43:48 +0000
Message-ID: <147848.c981957531@nixpkgs.nixlore.dev>
In-Reply-To: <147848@nixpkgs.nixlore.dev>
References: <147848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147848#issuecomment-981957531
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yayayayaka That's because of the update to Nix 2.4. I have a fix in #147506 (https://github.com/NixOS/nixpkgs/pull/147506/commits/252fcd3eab4bcbc906542f14075794749951fa77), but maybe I should just split that out into its own PR.
