From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at unstable-2022-09-30
Date: Wed, 15 Feb 2023 21:28:02 +0000
Message-ID: <194099.c1432057310@nixpkgs.nixlore.dev>
In-Reply-To: <194099@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099#issuecomment-1432057310
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to see all the progress here. Out of curiosity: do folks see value in adding the [tigerbeetle clients](https://github.com/tigerbeetledb/tigerbeetle/tree/main/src/clients) to nixpkgs? If yes, where would these need to be added? I'm personally particularly interested in the Go and C clients.

I see that adding `tigerbeetle-node` would require use of `node2nix`, which I'm unfortunately unfamiliar with currently.
