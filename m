From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] lynx: 2.8.9 -> 2.9.0dev.12
Date: Fri, 13 Oct 2023 11:47:02 +0000
Message-ID: <259762.r1676311323@nixpkgs.nixlore.dev>
In-Reply-To: <259762@nixpkgs.nixlore.dev>
References: <259762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259762#pullrequestreview-1676311323
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, fixes building with Clang 16 on x86_64-darwin and x86_64-linux.

500 rebuilds and below can retarget to master.

Reviewed-by: toonn <toonn@users.noreply.github.com>
