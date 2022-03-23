From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: 7.0.2 -> 7.1.0
Date: Wed, 23 Mar 2022 02:18:17 +0000
Message-ID: <164526.c1075838282@nixpkgs.nixlore.dev>
In-Reply-To: <164526@nixpkgs.nixlore.dev>
References: <164526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164526#issuecomment-1075838282
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On one hand, we could. On the other, I don't see any easy or clean way to parameterize it in a way where it would actually test the varnish package that it's called through instead of using the default package.
