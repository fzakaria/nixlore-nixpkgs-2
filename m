From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteor: fix LD_LIBRARY_PATH #216969
Date: Fri, 28 Apr 2023 16:54:11 +0000
Message-ID: <228755.c1527830115@nixpkgs.nixlore.dev>
In-Reply-To: <228755@nixpkgs.nixlore.dev>
References: <228755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228755#issuecomment-1527830115
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked and `lzma` is actually a alias for `xz` and aliases aren't allowed in nixpkgs

remember to squash the commits in to a single commit
