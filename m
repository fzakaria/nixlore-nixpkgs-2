From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Thu, 16 Feb 2023 17:45:21 +0000
Message-ID: <216422.c1433474386@nixpkgs.nixlore.dev>
In-Reply-To: <216422@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#issuecomment-1433474386
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true that zcash may build without including the latest changes to tl-expected. However, in the spirit of correctness I think we should wait until @daira's changes (which were approved and merged) are available in nixpkgs.

I got the ball rolling with #216551. Hopefully it can be merged soon.
