From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Release_schedule?=
Date: Sun, 13 Nov 2022 00:59:12 +0000
Message-ID: <193585.c1312607393@nixpkgs.nixlore.dev>
In-Reply-To: <193585@nixpkgs.nixlore.dev>
References: <193585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193585#issuecomment-1312607393
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That staging-next has been opened earlier today and that means `staging` is now free to receive breaking changes again. They will not arrive in the release.

We started staging-next two days early due to the available compute capacity on hydra, but if there are still changes that should pass through there they can still be targeted at `staging-next`.
