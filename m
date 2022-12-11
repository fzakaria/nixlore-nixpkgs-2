From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy-boto3-*: init at 1.26.0.post1
Date: Sun, 11 Dec 2022 19:31:06 +0000
Message-ID: <205103.c1345637052@nixpkgs.nixlore.dev>
In-Reply-To: <205103@nixpkgs.nixlore.dev>
References: <205103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205103#issuecomment-1345637052
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the advice @SuperSandro2000! I'll take it into consideration, but managing multiple package managers in parallel is a huge pain compared to just relying on what's in nixpkgs. Also, by relying on nixpkgs I can get the pre-built packages from the caches, rather than building them myself.
