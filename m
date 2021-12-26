From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 13.8.0 -> 13.9.1
Date: Sun, 26 Dec 2021 13:38:23 +0000
Message-ID: <152116.c1001182963@nixpkgs.nixlore.dev>
In-Reply-To: <152116@nixpkgs.nixlore.dev>
References: <152116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152116#issuecomment-1001182963
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely needs a Backport to 21.05 and 21.11 as log4j was updated https://mediathekview.de/changelog/13-8-1/

It needs Java 17 as well.
