From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-xtrabackup_8_0: 8.0.29-22 -> 8.0.34-29
Date: Wed, 04 Oct 2023 19:58:38 +0000
Message-ID: <258686.c1747549777@nixpkgs.nixlore.dev>
In-Reply-To: <258686@nixpkgs.nixlore.dev>
References: <258686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258686#issuecomment-1747549777
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dpausp Is this something we'd like to backport to 23.05 or is waiting for 23.11 sufficient?

Makes sense, also to get rid of the openssl 1.1 dependency. Requested back-port now.
