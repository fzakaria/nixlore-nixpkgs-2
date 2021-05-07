From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django: fix CVE-2021-32052
Date: Fri, 07 May 2021 10:02:17 +0000
Message-ID: <121920.c834231824@nixpkgs.nixlore.dev>
In-Reply-To: <121920@nixpkgs.nixlore.dev>
References: <121920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121920#issuecomment-834231824
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, nixpkgs is not [yet] affected by this CVE as we do not ship python-3.9.5+.

We should still backport: https://github.com/NixOS/nixpkgs/pull/122009
