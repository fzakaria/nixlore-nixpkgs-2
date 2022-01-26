From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add jq
Date: Wed, 26 Jan 2022 04:51:07 +0000
Message-ID: <156569.r863109959@nixpkgs.nixlore.dev>
In-Reply-To: <156569@nixpkgs.nixlore.dev>
References: <156569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156569#pullrequestreview-863109959
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seeing all that urlwatch-unrelated stuff in `propagatedBuildInputs` here, I cannot argue against adding `jq`. That said, I'm pondering whether there is not a better way to add libraries for hooks. As far as I'm concerned, I'm simply spawning subprocesses and have stopped worrying about Python a long time ago =) 

https://p.krebsco.de/0525qq1

Reviewed-by: 4z3 <4z3@users.noreply.github.com>
