From: "aiverson" <aiverson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch several Zachtronics games.
Date: Fri, 31 Jul 2020 22:49:11 +0000
Message-ID: <93205.c667416974@nixpkgs.nixlore.dev>
In-Reply-To: <93205@nixpkgs.nixlore.dev>
References: <93205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93205#issuecomment-667416974
X-GitHub-Login: aiverson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with the PR also fails to launch the game on my system. I used the steam validate local files tool to ensure that my local install is intact first. The logs seem the same as well, complaining about /etc/ld.so.cache.

And I did verify that I was using the new steam command to test using `which`.
