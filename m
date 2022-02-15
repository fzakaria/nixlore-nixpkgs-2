From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.semantic-version: 2.8.5 -> 2.9.0
Date: Tue, 15 Feb 2022 10:24:21 +0000
Message-ID: <159557.r882769574@nixpkgs.nixlore.dev>
In-Reply-To: <159557@nixpkgs.nixlore.dev>
References: <159557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159557#pullrequestreview-882769574
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> We can always add support for < 3.7 if needed. Everything below 3.7 is EOL and the approx. 10 packages which requires `semantic-version` in Nixpkgs should be fine as far as I can tell.

Oh, right. I thought it was more used. I guess it is just fine then. Thanks for targeting staging.

Reviewed-by: layus <layus@users.noreply.github.com>
