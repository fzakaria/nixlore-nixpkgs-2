From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] hledger_1_29_2: fix dependency toward hledger-lib
Date: Thu, 25 May 2023 22:49:05 +0000
Message-ID: <233986.c1563601851@nixpkgs.nixlore.dev>
In-Reply-To: <233986@nixpkgs.nixlore.dev>
References: <233986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233986#issuecomment-1563601851
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, can Haskell packages go directly to release-23.05?

Some Haskell-related changes are able to be backported directly (especially immediately after branch-off).

This appears to be one of those changes.
