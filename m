From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `haskell.lib.incremental` utility
Date: Thu, 01 Dec 2022 23:09:49 +0000
Message-ID: <204020.c1334564196@nixpkgs.nixlore.dev>
In-Reply-To: <204020@nixpkgs.nixlore.dev>
References: <204020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204020#issuecomment-1334564196
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the base branch for this is `master` for now instead of `haskell-updates` as there are a large number of build failures for us internally on the latest `haskell-updates` branch and I'm using our internal repository for stress testing this.  Once we upgrade internally to build against the latest `haskell-updates` builds I'll switch this PR's base branch
