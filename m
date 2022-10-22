From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krill: 0.10.0 -> 0.11.0
Date: Sat, 22 Oct 2022 07:47:38 +0000
Message-ID: <190571.c1287667362@nixpkgs.nixlore.dev>
In-Reply-To: <190571@nixpkgs.nixlore.dev>
References: <190571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190571#issuecomment-1287667362
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changelog url doesn't work anymore

Looks like it is [not a regression that introduced in this PR](https://github.com/NLnetLabs/krill/commit/24adcae2eaa1745f9a7592d55974d049bb5f6280) so I guess it is okay not to block this update with this reason :thinking: 

Builds on x86_64-darwin using github-actions, took me 1h so not surprised if ofborg timeout

![屏幕截图 2022-10-22 15 43 17](https://user-images.githubusercontent.com/20080233/197327401-68fc5b08-4c04-4d52-affb-2af0b99ab158.png)

(I assume this can be merged with https://github.com/NixOS/nixpkgs/pull/190571/commits/684d02aeea9ba4d9ce2d6f22e890d98454eca0d8, please comment if I missed anything :bowing_woman:)
