From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: 1.1.2 -> 1.2.0
Date: Thu, 12 Aug 2021 10:59:22 +0000
Message-ID: <133609.r728460125@nixpkgs.nixlore.dev>
In-Reply-To: <133609@nixpkgs.nixlore.dev>
References: <133609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133609#pullrequestreview-728460125
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Things tested:

- `refetch=1 pkgs/applications/blockchains/btcpayserver/update.sh` produces the same content as this PR.
- The package builds and the nix-bitcoin VM test succeeds.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
