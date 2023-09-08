From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Fri, 08 Sep 2023 19:21:22 +0000
Message-ID: <246515.c1712123340@nixpkgs.nixlore.dev>
In-Reply-To: <246515@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#issuecomment-1712123340
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, just a normal `nixos-rebuild switch`... 🤔

Well then the sandbox should be enabled by default. Please ensure that your `/etc/nix/nix.conf` contains `sandbox = true`.
