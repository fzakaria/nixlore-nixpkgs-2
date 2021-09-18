From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add isMachO helper function
Date: Sat, 18 Sep 2021 11:47:05 +0000
Message-ID: <138334.c922264428@nixpkgs.nixlore.dev>
In-Reply-To: <138334@nixpkgs.nixlore.dev>
References: <138334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138334#issuecomment-922264428
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason why this can't be a darwin-specific setup hook? I don't imagine we'd need this on Linux.
