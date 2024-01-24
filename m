From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshcentral: 1.1.6 -> 1.1.19
Date: Wed, 24 Jan 2024 16:50:23 +0000
Message-ID: <227042.c1908534567@nixpkgs.nixlore.dev>
In-Reply-To: <227042@nixpkgs.nixlore.dev>
References: <227042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227042#issuecomment-1908534567
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removed `offlineCache` for now: while I do acknowledge that we should probably switch, that one isn't used and it doesn't make any sense to build it.

It is used because there is no `yarn.nix`.
