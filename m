From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 4.4.1 -> 4.5.0
Date: Tue, 28 Sep 2021 23:44:07 +0000
Message-ID: <139652.c929702590@nixpkgs.nixlore.dev>
In-Reply-To: <139652@nixpkgs.nixlore.dev>
References: <139652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139652#issuecomment-929702590
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@centromere FYI there will be a new 4.5.1 release of `zcash` soon:
https://github.com/zcash/zcash/pull/5330/files#diff-e04cb1e9f29f76897c6b84334238f621ff45ba13cf180ad1d0d442d50ebe51f7R7

But it only impacts testnet nodes:
> These bugs do not affect mainnet, as `zcashd v4.5.0` only set the activation
height for NU5 on testnet for testing purposes.
