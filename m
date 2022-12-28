From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Wed, 28 Dec 2022 13:37:59 +0000
Message-ID: <204031.c1366659750@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1366659750
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > There's two topics here, the first is adding `xdg-utils` to the PATH which I have already done.

/embarrassed, I thought it wasn't added, even though I see now it already was in what I added an approval for. My bad!

> The second is exactly how to do so in the derivation. The suggestion was to make a variable called `binPath` to store the path in, which is then used later.

I vote wait for it to be needed (once more derivations must be added to "binPath").
