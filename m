From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipfs auto migrations
Date: Tue, 31 Aug 2021 11:14:08 +0000
Message-ID: <136261.c909139751@nixpkgs.nixlore.dev>
In-Reply-To: <136261@nixpkgs.nixlore.dev>
References: <136261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136261#issuecomment-909139751
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you actually test the migration? It may be that fs-repo-migrations assumes interactive mode and you need to pass `-y` or something, not entirely sure though.
