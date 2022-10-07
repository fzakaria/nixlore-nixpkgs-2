From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Fri, 07 Oct 2022 20:43:45 +0000
Message-ID: <161124.r1135056503@nixpkgs.nixlore.dev>
In-Reply-To: <161124@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#pullrequestreview-1135056503
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks reasonable, but could do with a small entry in the release notes. (`checkConfig = false` does behave noticably differently now after all)
