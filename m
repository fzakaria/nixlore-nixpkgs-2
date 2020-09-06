From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tippecanoe: 1.35.0 -> 1.36.0
Date: Sun, 06 Sep 2020 12:32:13 +0000
Message-ID: <96409.c687777663@nixpkgs.nixlore.dev>
In-Reply-To: <96409@nixpkgs.nixlore.dev>
References: <96409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96409#issuecomment-687777663
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sad, but I guess it's the best thing to do. Might be worth opening a ticket upstream letting them know that their `coalesce-tract` test may have issues on non-x86.

* marked as broken on aarch64
* upstream issue https://github.com/mapbox/tippecanoe/issues/881
