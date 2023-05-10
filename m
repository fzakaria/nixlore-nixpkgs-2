From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd: use packaged libjaylink and jimtcl instead of bundled copies
Date: Wed, 10 May 2023 08:00:49 +0000
Message-ID: <230806.c1541530901@nixpkgs.nixlore.dev>
In-Reply-To: <230806@nixpkgs.nixlore.dev>
References: <230806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230806#issuecomment-1541530901
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I've added a commit to change `platforms` for libjaylink as you suggested. I don't have any way of testing on darwin but I guess ofborg can do that for us.
