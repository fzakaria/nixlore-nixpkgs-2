From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btcpayserver: 1.3.7 -> 1.4.3
Date: Tue, 01 Feb 2022 16:17:10 +0000
Message-ID: <157707.c1027021184@nixpkgs.nixlore.dev>
In-Reply-To: <157707@nixpkgs.nixlore.dev>
References: <157707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157707#issuecomment-1027021184
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing line `chains=btc,lbtc` from the btcpayserver config file fixes the service. So lbct (liquid) support is broken in v1.4.2. I'd wait with the upgrade until this is fixed.

Yeah, I've been troubleshooting that too. Have you found the issue upstream?
