From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] kernelshark: 2.2.0 -> 2.2.1
Date: Mon, 17 Jul 2023 20:48:46 +0000
Message-ID: <243730.r1533676674@nixpkgs.nixlore.dev>
In-Reply-To: <243730@nixpkgs.nixlore.dev>
References: <243730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243730#pullrequestreview-1533676674
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I use this extensively for some days without problems. Qualifies for backporting because it fixes a segfault when reading the trace data file.

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
