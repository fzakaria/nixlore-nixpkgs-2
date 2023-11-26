From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Sun, 26 Nov 2023 17:54:31 +0000
Message-ID: <117501.c1826847127@nixpkgs.nixlore.dev>
In-Reply-To: <117501@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#issuecomment-1826847127
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whether the `cfg.redis.createLocally` option should be removed? Apparently it's not needed.
