From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 6.0.0 -> 6.0.1
Date: Sun, 21 Nov 2021 22:43:11 +0000
Message-ID: <146823.c974911088@nixpkgs.nixlore.dev>
In-Reply-To: <146823@nixpkgs.nixlore.dev>
References: <146823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146823#issuecomment-974911088
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I think the issue is jemalloc on aarch64-darwin. Not sure why though. Unfortunately I don't have access to a machine to test this on.
