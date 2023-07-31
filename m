From: "lfdominguez-servinfo" <lfdominguez-servinfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Vulkan 1.3.259 bullshittery
Date: Mon, 31 Jul 2023 14:48:12 +0000
Message-ID: <245954.c1658524673@nixpkgs.nixlore.dev>
In-Reply-To: <245954@nixpkgs.nixlore.dev>
References: <245954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245954#issuecomment-1658524673
X-GitHub-Login: lfdominguez-servinfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't even understand why you even discuss putting something unstable, that's a no-go on every system that merely respects its stability. If required, I propose a name like `*-edge` or something similar, that does not interfere with all the other packages in the repository. The user when looking for a package expects it to be based on releases and not on a hash of a commit from the development branch, it's pitiful.
