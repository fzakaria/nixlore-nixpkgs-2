From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.parsy: 1.4.0 -> 2.1
Date: Sun, 16 Apr 2023 14:58:05 +0000
Message-ID: <226254.c1510406489@nixpkgs.nixlore.dev>
In-Reply-To: <226254@nixpkgs.nixlore.dev>
References: <226254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226254#issuecomment-1510406489
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Post patching duckdb-engine 0.6.9 to allow sqlalchemy >=2 results in failing duckdb-engine tests. I think it's unrelated to this PR entirely.
