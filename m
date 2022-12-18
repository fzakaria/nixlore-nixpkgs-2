From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.0 -> 6.1
Date: Sun, 18 Dec 2022 14:48:55 +0000
Message-ID: <206699.r1222039320@nixpkgs.nixlore.dev>
In-Reply-To: <206699@nixpkgs.nixlore.dev>
References: <206699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206699#pullrequestreview-1222039320
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested `strace ...` and `strace -p PID` and did not encounter issues on x86_64 NixOS 22.11.

I think this could go straight to `master` instead of `staging`, though?

Reviewed-by: ivan <ivan@users.noreply.github.com>
