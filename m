From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-soundcloud: 3.0.1 -> 3.0.2
Date: Wed, 23 Aug 2023 14:43:34 +0000
Message-ID: <250966.c1690095467@nixpkgs.nixlore.dev>
In-Reply-To: <250966@nixpkgs.nixlore.dev>
References: <250966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250966#issuecomment-1690095467
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you need to add beautifulsoup4 to the dependency list

https://github.com/mopidy/mopidy-soundcloud/compare/v3.0.1...v3.0.2#diff-fa602a8a75dc9dcc92261bac5f533c2a85e34fcceaff63b3a3a81d9acde2fc52R33
