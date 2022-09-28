From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.debugpy: fix thread crashes in tests on aarch64-darwin
Date: Wed, 28 Sep 2022 23:13:50 +0000
Message-ID: <193254.c1261559422@nixpkgs.nixlore.dev>
In-Reply-To: <193254@nixpkgs.nixlore.dev>
References: <193254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193254#issuecomment-1261559422
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good.  I tested it and the `no_proxy` solution seems to work as well.  I changed the PR to use this solution.
