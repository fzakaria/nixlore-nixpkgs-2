From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxmaxima: 21.05.2 -> 21.11.0, and more
Date: Mon, 29 Nov 2021 21:51:11 +0000
Message-ID: <147828.c982056295@nixpkgs.nixlore.dev>
In-Reply-To: <147828@nixpkgs.nixlore.dev>
References: <147828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147828#issuecomment-982056295
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Sage testsuite ran successfully on x86_64-linux according to ofBorg, which should be enough testing. I wish `python3.9-debugpy-1.5.1` were not broken on aarch64-linux so we could run the testsuite there too, but this is a preexisting problem and I won't have time to look at it until next week, so I am happy with testing only on x86_64-linux.
