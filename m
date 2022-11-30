From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vortex mod manager
Date: Wed, 30 Nov 2022 08:24:25 +0000
Message-ID: <147228.c1331795604@nixpkgs.nixlore.dev>
In-Reply-To: <147228@nixpkgs.nixlore.dev>
References: <147228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147228#issuecomment-1331795604
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't build just like that, there are some of the dependencies that need to be patched and overall requires some more native deps like mono and freefont, it should be package-able after some time though. I have managed to run it on my system but it is one of the forks (by the person who was helping with the stuff related to the linux "port") and that fork has some extensions disabled due to win-only headers of those deps.
