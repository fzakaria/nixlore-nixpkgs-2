From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Tue, 19 Apr 2022 04:55:52 +0000
Message-ID: <168071.c1102035690@nixpkgs.nixlore.dev>
In-Reply-To: <168071@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#issuecomment-1102035690
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not quite.

The test flags and such can be removed, since all tests pass with the other call to tests.py.

I'd suggest reopening and merging, since this is how upstream handles tests.
