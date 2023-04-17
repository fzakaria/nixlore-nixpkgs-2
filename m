From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honggfuzz: install libraries, too
Date: Mon, 17 Apr 2023 17:15:13 +0000
Message-ID: <226592.c1511769968@nixpkgs.nixlore.dev>
In-Reply-To: <226592@nixpkgs.nixlore.dev>
References: <226592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226592#issuecomment-1511769968
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` works fine on my M2 Asahi Linux laptop; and it's also over 2x faster in some simple tests versus my Ryzen 5600X? Despite being only 4 cores and a laptop (150,000/exec/second) vs 6 cores on a desktop (80,000/exec/second)? Good stuff.
