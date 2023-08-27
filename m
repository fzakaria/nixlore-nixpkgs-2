From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: fix ui commit hash
Date: Sun, 27 Aug 2023 12:40:57 +0000
Message-ID: <250396.c1694658369@nixpkgs.nixlore.dev>
In-Reply-To: <250396@nixpkgs.nixlore.dev>
References: <250396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250396#issuecomment-1694658369
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`building lemmy-ui (buildPhase): $ webpack --env COMMIT_HASH=0.18.4 --mode=production` seems promising.....

aaand it works! https://lemmy.neoney.dev
