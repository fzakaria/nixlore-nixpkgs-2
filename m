From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 8.6.3 -> 8.11.1
Date: Sat, 26 Feb 2022 16:30:56 +0000
Message-ID: <161875.c1052279967@nixpkgs.nixlore.dev>
In-Reply-To: <161875@nixpkgs.nixlore.dev>
References: <161875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161875#issuecomment-1052279967
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think doing https://github.com/NixOS/nixpkgs/pull/120556#issuecomment-827523280 to fix the test would be fine. I think the problem mostly is that nobody who commented is using solr and cares enough but with some additional testing I think merging would be fine. E.g. I personally just triaged the other PR because it fixes security issues but I never used solr.
