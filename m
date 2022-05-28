From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] php: Drop PHP 7.4
Date: Sat, 28 May 2022 16:28:31 +0000
Message-ID: <174555.r988536490@nixpkgs.nixlore.dev>
In-Reply-To: <174555@nixpkgs.nixlore.dev>
References: <174555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174555#pullrequestreview-988536490
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> They state that they support PHP 8.1:
> https://snipe-it.readme.io/docs/requirements

This is not correct. (See [requirements for the v5.4.4 release](https://snipe-it.readme.io/v5.4.4/docs/requirements))

v6.0.1, which is ready for merge (https://github.com/NixOS/nixpkgs/pull/173272), does not require that constraint anymore, though.
