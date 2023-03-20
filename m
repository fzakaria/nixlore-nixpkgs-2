From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Mon, 20 Mar 2023 19:11:29 +0000
Message-ID: <221716.c1476795727@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#issuecomment-1476795727
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is still pretty big, this approach sounds fine to me as a (perhaps temporary) solution to not have to update the hashes every time! Would also like the other NAT members to take a look (ping @aakropotkin, can't request a review from you since you don't have the commit bit :P)
