From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix darwin build
Date: Sun, 03 Apr 2022 15:24:54 +0000
Message-ID: <166256.c1086891063@nixpkgs.nixlore.dev>
In-Reply-To: <166256@nixpkgs.nixlore.dev>
References: <166256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166256#issuecomment-1086891063
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix has broken the build for everything that isn't macOS. Please wait for the review of one of the maintainers next time or at least test it on another platform. Opened https://github.com/NixOS/nixpkgs/pull/167045 to fix it.
