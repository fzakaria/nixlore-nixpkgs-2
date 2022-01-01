From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Sat, 01 Jan 2022 13:36:25 +0000
Message-ID: <144590.c1003560442@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-1003560442
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still this (minor) issue:
> Metric, PreferredSource, Protocol, Scope, Source and Table are technically not route options, in the sense used in the manual

Otherwise the change looks good.
