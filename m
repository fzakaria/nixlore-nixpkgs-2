From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python311Packages.devpi-common: 3.7.2 -> 4.0.0; unbreak
Date: Fri, 13 Oct 2023 13:53:26 +0000
Message-ID: <260895.c1761561047@nixpkgs.nixlore.dev>
In-Reply-To: <260895@nixpkgs.nixlore.dev>
References: <260895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260895#issuecomment-1761561047
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260895` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist

  8 packages built:

- python310Packages.devpi-common
- python310Packages.devpi-common.dist
- python310Packages.setuptools-changelog-shortener
- python310Packages.setuptools-changelog-shortener.dist
- python311Packages.devpi-common
- python311Packages.devpi-common.dist
- python311Packages.setuptools-changelog-shortener
- python311Packages.setuptools-changelog-shortener.dist
