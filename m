From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: no DocBook for mkPackageOption
Date: Mon, 09 Oct 2023 14:27:21 +0000
Message-ID: <259927.r1664583861@nixpkgs.nixlore.dev>
In-Reply-To: <259927@nixpkgs.nixlore.dev>
References: <259927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259927#pullrequestreview-1664583861
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good, but preferrably we'd merge this only into 24.05 (since, technically, 23.11 is still a part of the transition timeline). not going to insist on this any more though since 23.05 will only be alive for a month after 23.11 is out and non-`*MD` options that work for both aren't hard to write

Reviewed-by: pennae <pennae@users.noreply.github.com>
