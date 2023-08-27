From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: backport PR 296
Date: Sun, 27 Aug 2023 21:14:41 +0000
Message-ID: <251800.c1694763635@nixpkgs.nixlore.dev>
In-Reply-To: <251800@nixpkgs.nixlore.dev>
References: <251800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251800#issuecomment-1694763635
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added the necessary to update correctly the default path in the derivation.

So you tested if adding `https://patch-diff.githubusercontent.com/raw/ErikReider/SwayNotificationCenter/pull/296.patch` to the patches would be enough instead of moving us 10 commits into the unstable?

(Not trying to be aggressive, just asking as it sounds like a better solution)
