From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2023.7.0 -> 2023.7.3
Date: Fri, 04 Aug 2023 12:24:52 +0000
Message-ID: <245771.c1665526286@nixpkgs.nixlore.dev>
In-Reply-To: <245771@nixpkgs.nixlore.dev>
References: <245771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245771#issuecomment-1665526286
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For [reasons I do not understand](https://r.ryantm.com/log/cloudflared/2023-07-22.log) the automatic updates choked on this (cc: @ryantm)

> vendor folder exists, please set 'vendorHash = null;'

Looks like it doesn't like the vendor folder
