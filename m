From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wagtail: 4.2 -> 4.2.2
Date: Tue, 25 Apr 2023 22:01:44 +0000
Message-ID: <227822.r1400824608@nixpkgs.nixlore.dev>
In-Reply-To: <227822@nixpkgs.nixlore.dev>
References: <227822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227822#pullrequestreview-1400824608
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything looks good, nixpkgs-review is happy on x86_64. 4.2.1 and 4.2.2 are bugfix/securty releases.

https://docs.wagtail.org/en/stable/releases/4.2.1.html
https://docs.wagtail.org/en/stable/releases/4.2.2.html

Result of `nixpkgs-review pr 227822` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- python310Packages.wagtail
- python310Packages.wagtail-factories
- python310Packages.wagtail-factories.dist
- python310Packages.wagtail-localize
- python310Packages.wagtail-localize.dist
- python310Packages.wagtail.dist
- python311Packages.wagtail
- python311Packages.wagtail-factories
- python311Packages.wagtail-factories.dist
- python311Packages.wagtail-localize
- python311Packages.wagtail-localize.dist
- python311Packages.wagtail.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
