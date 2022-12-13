From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: module fod wants different hashes
Date: Tue, 13 Dec 2022 03:42:32 +0000
Message-ID: <205842.c1347701565@nixpkgs.nixlore.dev>
In-Reply-To: <205842@nixpkgs.nixlore.dev>
References: <205842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205842#issuecomment-1347701565
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean your example doesn't have consistent hashes when using `proxyVendor`?

That is correct, and why I provided the tarball in the description. I have not been able to reproduce it otherwise, and hopefully that shell of a reproducer does the same on other people's machines.
