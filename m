From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Sat, 12 Aug 2023 13:27:31 +0000
Message-ID: <230569.c1675915469@nixpkgs.nixlore.dev>
In-Reply-To: <230569@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#issuecomment-1675915469
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like bumping Gem to latest unstable made that build at least. Still need to make cyclone work though.

Would also be nice to see a stable release for Gem instead of calling the package name "gem-unstable": https://github.com/umlaeute/Gem/issues/371
