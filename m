From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: init at 0.12.7
Date: Fri, 03 Dec 2021 01:07:18 +0000
Message-ID: <138474.c985128810@nixpkgs.nixlore.dev>
In-Reply-To: <138474@nixpkgs.nixlore.dev>
References: <138474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138474#issuecomment-985128810
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I upgraded 0.12.2 -> 0.12.7 which allowed us to turn on the test suite now that https://github.com/wandb/client/issues/2682 has been resolved. It has also been squashed into two commits: one for yaspin and one for wandb.

If there are no objections in the next few days I'll go ahead and merge.
