From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btcpayserver: 1.7.2 -> 1.7.3
Date: Sat, 24 Dec 2022 18:56:49 +0000
Message-ID: <207414.c1364571743@nixpkgs.nixlore.dev>
In-Reply-To: <207414@nixpkgs.nixlore.dev>
References: <207414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207414#issuecomment-1364571743
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps altcoin support should be enabled by default?  Does it bring in more dependencies?

I am not sure this is a good idea since it does not receive enough testing upstream (as in most of the upstream maintainers care only about bitcoin and don't test other coins regularly).
