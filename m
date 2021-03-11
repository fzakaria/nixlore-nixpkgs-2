From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: 1.0.6.8 -> 1.0.7.0
Date: Thu, 11 Mar 2021 15:48:12 +0000
Message-ID: <115954.r609913631@nixpkgs.nixlore.dev>
In-Reply-To: <115954@nixpkgs.nixlore.dev>
References: <115954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115954#pullrequestreview-609913631
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Things tested:
- `pkgs/applications/blockchains/nbxplorer./update.sh` and
   `pkgs/applications/blockchains/btcpayserver/update.sh` produce the same content as this PR.
- The package builds and the nix-bitcoin VM test succeeds.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
