From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: use overrideScope instead of packageOverrides
Date: Thu, 03 Aug 2023 15:02:09 +0000
Message-ID: <246573.c1664153831@nixpkgs.nixlore.dev>
In-Reply-To: <246573@nixpkgs.nixlore.dev>
References: <246573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246573#issuecomment-1664153831
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I can't say I fully understand the effects of this, but it looks like a good change from what I can tell.

Hopefully I'll find time in the near future to catch up with Sage modularization, and then these overrides will be just normal Python modules (accessible from the standard Python package set).
