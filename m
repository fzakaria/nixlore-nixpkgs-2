From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-network_2_6_3_1: disable test suite
Date: Tue, 16 Mar 2021 01:12:11 +0000
Message-ID: <116428.c799868307@nixpkgs.nixlore.dev>
In-Reply-To: <116428@nixpkgs.nixlore.dev>
References: <116428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116428#issuecomment-799868307
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs Thanks for sending this in.

In general we try to merge all Haskell-related things to the `haskell-updates` branch (partly just to make sure there are no merge conflicts when merging `haskell-updates` into `master`).

Luckily now we have actions rebasing, so I just rebased this onto `haskell-updates`.

This LGTM
