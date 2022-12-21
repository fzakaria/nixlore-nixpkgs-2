From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Wed, 21 Dec 2022 13:47:38 +0000
Message-ID: <89380.c1361333074@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1361333074
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would recommend to integrate nix with btrfs instead of creating a custom application-layer solution

The specifics of the use case have exploitable context (see some of the comments above).

This is what makes an app-layer solution based on widely used standards / libraries appealing.
