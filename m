From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Sat, 26 Nov 2022 11:53:44 +0000
Message-ID: <202022.c1328032904@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1328032904
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Before merging this, we should get https://github.com/NixOS/nixpkgs/pull/200063 in (and port it to GHC 9.2.5). Not sure it makes sense right away, as its a set rebuild. OTOH Hydra isn't too busy atm, so maybe it's a good opportunity.
