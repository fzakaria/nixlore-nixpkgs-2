From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btcpayserver: 1.7.2 -> 1.7.3
Date: Mon, 09 Jan 2023 18:11:15 +0000
Message-ID: <207414.c1376044666@nixpkgs.nixlore.dev>
In-Reply-To: <207414@nixpkgs.nixlore.dev>
References: <207414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207414#issuecomment-1376044666
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `refetch=1 pkgs/applications/blockchains/btcpayserver/update.sh` produces the same content as this PR.
- [x] Pkgs `btcpayserver`, `btcpayserver-altcoins` build on `x86_64-linux`
- [x] The [nix-bitcoin VM test](https://gist.github.com/cd529147465fe1da92d8c4b1971f8c9e) succeeds on `x86_64-linux`.
