From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: 0.4.1 -> 0.5.0
Date: Wed, 03 Jun 2020 00:09:19 +0000
Message-ID: <89081.c637878918@nixpkgs.nixlore.dev>
In-Reply-To: <89081@nixpkgs.nixlore.dev>
References: <89081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89081#issuecomment-637878918
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mentioned change is this (new fields added to a struct):

https://github.com/anrieff/libcpuid/commit/25d0614811991c855ce7db0d898dbc6200dfa840#diff-6697d48673dac72fc55791c7736709a7

This looks OK; changelog looks good and the bot has built all packages that depend on this.
