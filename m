From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccoctl: init at 4.13.0
Date: Sat, 26 Aug 2023 12:29:58 +0000
Message-ID: <251499.c1694330842@nixpkgs.nixlore.dev>
In-Reply-To: <251499@nixpkgs.nixlore.dev>
References: <251499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251499#issuecomment-1694330842
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of nixpkgs-review pr 251499 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

Can you try again? I think the problem was that the revision needs to be pinned because they don't publish normal git tags. The build worked on the first try on my machine but not on second.
