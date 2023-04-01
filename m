From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: update configuration
Date: Sat, 01 Apr 2023 18:27:53 +0000
Message-ID: <208605.c1493068120@nixpkgs.nixlore.dev>
In-Reply-To: <208605@nixpkgs.nixlore.dev>
References: <208605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208605#issuecomment-1493068120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gpg doesn't work (problem was that `memlock`-syscalls were prohibited

Those kinds of errors are probably very unique to NixOS as most other distros or shipments do not do such hardenings.
