From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etebase-server: replace customIni with more flexible settings
Date: Sat, 27 Mar 2021 21:06:46 +0000
Message-ID: <113918.r622701348@nixpkgs.nixlore.dev>
In-Reply-To: <113918@nixpkgs.nixlore.dev>
References: <113918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113918#pullrequestreview-622701348
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall this looks pretty good to me! I've pointed a few things which could improve usability for this further.

Another thing you could consider if you feel like it, is to add a [NixOS test](https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests) for etebase-server (assuming this is possible at all).
