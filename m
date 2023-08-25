From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Fri, 25 Aug 2023 00:51:33 +0000
Message-ID: <246244.c1692601043@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1692601043
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also recently merged: #219421

Ah, I knew I'd seen something related to this recently. I guess it's more complex than just "`fortify3` is on by default but the fortify compatibility library for musl doesn't support it", then?
