From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Tue, 29 Sep 2020 19:54:06 +0000
Message-ID: <99004.c700950457@nixpkgs.nixlore.dev>
In-Reply-To: <99004@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#issuecomment-700950457
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some changes:
- centralized version number and hashes in srcs.nix
- filtered package.json to keep only name, version, and dependencies
- added an update script
