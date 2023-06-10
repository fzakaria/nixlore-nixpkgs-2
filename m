From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yarl: 1.8.2 -> 1.9.2
Date: Sat, 10 Jun 2023 12:17:11 +0000
Message-ID: <234880.c1585644447@nixpkgs.nixlore.dev>
In-Reply-To: <234880@nixpkgs.nixlore.dev>
References: <234880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234880#issuecomment-1585644447
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that this fixes a segmentation fault when starting Home Assistant on my Raspberry Pi 3 B+.

I can confirm too! Here are the changes applied to Home Assistant: https://github.com/gaelreyrol/nixos-config/commit/90d44c0dffab34edbf5fa45f6371749476a7cb9d
