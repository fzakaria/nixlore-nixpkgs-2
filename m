From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-23.05] matrix-appservice-irc: 0.38.0 -> 1.0.1
Date: Wed, 02 Aug 2023 23:35:42 +0000
Message-ID: <246344.c1663097667@nixpkgs.nixlore.dev>
In-Reply-To: <246344@nixpkgs.nixlore.dev>
References: <246344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246344#issuecomment-1663097667
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do we do?

I mean #214062 should be completely backwards compatible (it just adds a new command), so we could just backport it

(Edit: To be clear, there was no reason it wasn't backported at the time. I just didn't think much about it)
