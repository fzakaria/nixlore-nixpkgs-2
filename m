From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bisected Regression: Bismuth Broken
Date: Fri, 06 May 2022 22:26:20 +0000
Message-ID: <171318.c1120053332@nixpkgs.nixlore.dev>
In-Reply-To: <171318@nixpkgs.nixlore.dev>
References: <171318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171318#issuecomment-1120053332
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried:
1) Logging out
2) Loggin in to a termin via ctrl+alt+F1
3) `trash .{cache,config}/{k*,plasma*}
4) going back to the gui by ctrl+alt+F7

In the past I often fixed KDE update problems this way.
