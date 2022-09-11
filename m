From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] treewide: pin failing packages to openssl_1_1
Date: Sun, 11 Sep 2022 00:42:00 +0000
Message-ID: <190667.c1242827663@nixpkgs.nixlore.dev>
In-Reply-To: <190667@nixpkgs.nixlore.dev>
References: <190667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190667#issuecomment-1242827663
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix as many packages as possible by pinning openssl to 1.1 on the `staging-next` branch.

I will stop here with my PR, because there are too many packages (45).

I propose that we do a review of all this, merge, and see the result on Hydra in a few days.
What do you think?
