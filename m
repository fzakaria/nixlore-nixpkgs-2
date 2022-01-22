From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2022-01-13
Date: Sat, 22 Jan 2022 16:26:53 +0000
Message-ID: <154969.c1019302906@nixpkgs.nixlore.dev>
In-Reply-To: <154969@nixpkgs.nixlore.dev>
References: <154969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154969#issuecomment-1019302906
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://shells.darmstadt.ccc.de/~hexa/1739573.html

I think we should downgrade `sybil` (87 rdeps) again, which would also fix `testfixtures` (24 rdeps).
