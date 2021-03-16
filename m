From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package LibreWolf
Date: Tue, 16 Mar 2021 06:47:11 +0000
Message-ID: <94918.c800000555@nixpkgs.nixlore.dev>
In-Reply-To: <94918@nixpkgs.nixlore.dev>
References: <94918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94918#issuecomment-800000555
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also love the ability to replace Firefox.

I wonder if it would make sense to take the same approach that was taken for the Chromium browsers, and create a general `mkGeckoDerivation` that is then used by Firefox, Librewolf, and maybe even GNU IceCat's expressions.
