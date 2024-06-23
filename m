From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcov: 1.16 -> 2.1
Date: Sun, 23 Jun 2024 22:22:34 +0000
Message-ID: <234724.c2185341345@nixpkgs.nixlore.dev>
In-Reply-To: <234724@nixpkgs.nixlore.dev>
References: <234724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234724#issuecomment-2185341345
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As https://github.com/NixOS/nixpkgs/pull/234724#issuecomment-1568119779 indicates, an auto-update will not work, as [new module dependencies](https://github.com/linux-test-project/lcov/releases/tag/v2.0) have been introduced in v2.0. I've opened #322052 for a more involved update.
