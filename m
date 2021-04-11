From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix invalid cargoSha256
Date: Sun, 11 Apr 2021 19:39:24 +0000
Message-ID: <119148.c817361140@nixpkgs.nixlore.dev>
In-Reply-To: <119148@nixpkgs.nixlore.dev>
References: <119148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119148#issuecomment-817361140
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I needed to do this change once I tried updating to the latest `nixos-unstable` today. Weird that it works for you, maybe there's some caching involved?
