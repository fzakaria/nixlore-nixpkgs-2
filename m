From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.iproute 1.7.12 fails to pass the tests
Date: Wed, 31 May 2023 21:58:52 +0000
Message-ID: <231216.c1571018286@nixpkgs.nixlore.dev>
In-Reply-To: <231216@nixpkgs.nixlore.dev>
References: <231216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231216#issuecomment-1571018286
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`master` and `release-23.05` have GHC 9.2.8 by default with their RTS workaround, so this issue shouldn't come up either way.
