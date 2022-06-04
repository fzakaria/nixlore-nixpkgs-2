From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Add buildFromCabalSdist (faster, tested)
Date: Sat, 04 Jun 2022 22:12:19 +0000
Message-ID: <174176.r995958167@nixpkgs.nixlore.dev>
In-Reply-To: <174176@nixpkgs.nixlore.dev>
References: <174176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174176#pullrequestreview-995958167
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

1. I think the implementation is very good, thanks for the test!
2. I realized that my fear of making our library more confusing is 100% a documentation problem and giving the users different options for (even mildly) different usecases is exactly right.

I am okay with merging this. Any objections @NixOS/haskell ?

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
