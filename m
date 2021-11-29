From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fakedata: Disable test suite
Date: Mon, 29 Nov 2021 12:06:28 +0000
Message-ID: <147768.c981572698@nixpkgs.nixlore.dev>
In-Reply-To: <147768@nixpkgs.nixlore.dev>
References: <147768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147768#issuecomment-981572698
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, forgot to tell ofborg that these are in haskellPackages.

@ofborg build haskellPackages.fakedata haskellPackages.fakedata-quickcheck haskellPackages.hedgehog-fakedata
