From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: use ctest and skip failing test on macOS
Date: Mon, 04 Sep 2023 21:38:54 +0000
Message-ID: <251849.c1705716800@nixpkgs.nixlore.dev>
In-Reply-To: <251849@nixpkgs.nixlore.dev>
References: <251849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251849#issuecomment-1705716800
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the bug fixed on macOS 14?

I am not actually sure, as I don't have access to that version. However, Apple did respond to my bug report, so I hope they fixed it.  I would suggest revisiting this when macOS 14 is out, to check if the test can be re-enabled.

BTW version 0.10.7 is out now.
