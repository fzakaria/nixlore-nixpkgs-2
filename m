From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prometheus: 2.30.3 -> 2.35.0
Date: Fri, 22 Apr 2022 08:56:56 +0000
Message-ID: <168706.c1106210562@nixpkgs.nixlore.dev>
In-Reply-To: <168706@nixpkgs.nixlore.dev>
References: <168706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168706#issuecomment-1106210562
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, tested on x86_64-linux through `gh pr checkout 168706 && nix -vL build .#nixosTests.prometheus`.
