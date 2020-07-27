From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Mon, 27 Jul 2020 07:24:57 +0000
Message-ID: <93700.c664169384@nixpkgs.nixlore.dev>
In-Reply-To: <93700@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#issuecomment-664169384
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse hmm, good point, but I don't consider this to be a major rewrite, at least running both testnet and mainnet networks at the same time is a standard feature that has been omitted in the previous module. I like the rewrite, the previous code was a mess (understandable, if we consider what a mess the upstream bitcoin node is).
> 
> @1000101 as mentioned, please note this change in the release notes and if possible, add yourself as maintainer (I guess you are fine with it given you added yourself to the test?).

@mmahut yeap, will do
