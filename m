From: "i-like-noodles" <i-like-noodles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: build the web ui
Date: Thu, 08 Sep 2022 13:26:21 +0000
Message-ID: <189639.c1240716625@nixpkgs.nixlore.dev>
In-Reply-To: <189639@nixpkgs.nixlore.dev>
References: <189639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189639#issuecomment-1240716625
X-GitHub-Login: i-like-noodles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evidently I did do it in the wrong order, I pressed sync in the github ui and then pulled that to rebase. Sorry for the mess and sorry for the pings!

Anyway, it looks like it's ok again now, there's only one change, so thanks for the steps needed to undo all those things. It's a good thing you're paying attention too, because the sed line was caused by an accidental autocompletion, it shouldn't be there. It is now how it should be.
