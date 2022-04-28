From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Add aarch64-darwin support
Date: Thu, 28 Apr 2022 06:23:01 +0000
Message-ID: <170715.c1111793689@nixpkgs.nixlore.dev>
In-Reply-To: <170715@nixpkgs.nixlore.dev>
References: <170715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170715#issuecomment-1111793689
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review said there's nothing to build.

Manually fetching and building appears to produce exact same output as without this patch on `x86_64-linux`. The binary appears to work (called with `--help` and `--version`). Looks good to me.
