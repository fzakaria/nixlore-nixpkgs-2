From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.reflex-dom-core: Remove obsolete patches
Date: Mon, 09 Nov 2020 22:30:13 +0000
Message-ID: <103239.c724317229@nixpkgs.nixlore.dev>
In-Reply-To: <103239@nixpkgs.nixlore.dev>
References: <103239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103239#issuecomment-724317229
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving this into review because the remaining override is kinda ugly … But it was like that before and the bug has not been fixed upstream, so I guess we can leave it like that.

Although I‘d had apreciated my past self to write a slightly more verbose comment on what exactly failed, if we would mark the package unbroken …
