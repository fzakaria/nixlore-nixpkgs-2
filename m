From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] crystal: remove pointless reference to crystal.lib
Date: Mon, 28 Mar 2022 01:29:49 +0000
Message-ID: <166026.c1080088785@nixpkgs.nixlore.dev>
In-Reply-To: <166026@nixpkgs.nixlore.dev>
References: <166026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166026#issuecomment-1080088785
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is technically more than a minor change, there should be no impact on crystal applications *and* their closures are *significantly* reduced.
